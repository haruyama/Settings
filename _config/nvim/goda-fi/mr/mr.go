// Package mr is the source "mr" of goda-fi.vim: the files lambdalisue/mr.vim
// recorded (a port of kuuote/ddu-source-mr, which has no goda-fi version).
// It calls the Vim script functions of mr.vim, so it does not need denops.
package mr

import (
	"context"
	"fmt"
	"maps"
	"path/filepath"
	"strings"
	"sync"
	"time"

	"github.com/Shougo/goda-fi-ext/ext/kind/file"
	"github.com/Shougo/goda-fi.vim/fi"
	"github.com/Shougo/goda.vim/sdk"
)

// hideFor is how long a deleted item is hidden: mr.vim rewrites its file only
// after g:mr#delay (200 ms), and until then its list still has the item.
const hideFor = 2 * time.Second

// Params are the source params.
type Params struct {
	// Kind: "mru" (used), "mrw" (written), "mrr" (repositories) or "mrd"
	// (directories).
	Kind string `json:"kind"`
	// Current: only the paths under the current directory.
	Current bool `json:"current"`
}

// decode returns the params over the defaults. Kind becomes a part of a
// function name, so nothing but the known ones is accepted.
func decode(v fi.Params) (Params, error) {
	p := Params{Kind: "mru"}
	if err := fi.Decode(v, &p); err != nil {
		return p, err
	}
	switch p.Kind {
	case "mru", "mrw", "mrr", "mrd":
		return p, nil
	}
	return p, fmt.Errorf("mr: unknown kind %q", p.Kind)
}

type source struct {
	mu sync.Mutex
	// deleted: until when an item is hidden.
	deleted map[key]time.Time
}

type key struct{ kind, path string }

// New returns the source.
func New() fi.Source { return &source{deleted: map[key]time.Time{}} }

func (*source) Name() string { return "mr" }
func (*source) Kind() string { return "file" }

func (s *source) Gather(ctx context.Context, h sdk.Host, a fi.GatherArgs, emit func([]fi.Item) error) error {
	p, err := decode(a.SourceParams)
	if err != nil {
		return err
	}
	raw, err := h.Call(ctx, "mr#"+p.Kind+"#list")
	if err != nil {
		return err
	}
	var paths []string
	if err := sdk.Decode(raw, &paths); err != nil {
		return err
	}
	return emit(items(s.visible(paths, p.Kind, time.Now()), p, a.Context.Cwd))
}

func (s *source) hide(kind, path string, now time.Time) {
	s.mu.Lock()
	defer s.mu.Unlock()
	s.deleted[key{kind, path}] = now.Add(hideFor)
}

// visible returns the paths without those just deleted.
func (s *source) visible(paths []string, kind string, now time.Time) []string {
	s.mu.Lock()
	defer s.mu.Unlock()
	maps.DeleteFunc(s.deleted, func(_ key, until time.Time) bool { return !now.Before(until) })
	out := make([]string, 0, len(paths))
	for _, path := range paths {
		if _, ok := s.deleted[key{kind, path}]; !ok {
			out = append(out, path)
		}
	}
	return out
}

func items(paths []string, p Params, cwd string) []fi.Item {
	isDir := p.Kind == "mrr" || p.Kind == "mrd"
	out := make([]fi.Item, 0, len(paths))
	for _, path := range paths {
		if p.Current && !under(cwd, path) {
			continue
		}
		out = append(out, fi.Item{
			Word:   path,
			Action: file.ActionData{Path: path, IsDirectory: isDir},
		})
	}
	return out
}

// under reports whether path is dir or in it.
func under(dir, path string) bool {
	rel, err := filepath.Rel(dir, path)
	return err == nil && rel != ".." && !strings.HasPrefix(rel, ".."+string(filepath.Separator))
}

// Actions has "delete", which removes the items from the record of mr.vim. It
// goes over that of the kind file, which deletes the files themselves.
func (s *source) Actions() map[string]fi.Action {
	return map[string]fi.Action{"delete": {
		Description: "Remove the items from the record of mr.vim (not the files).",
		Run: func(ctx context.Context, h sdk.Host, a fi.ActionArgs) (fi.ActionResult, error) {
			p, err := decode(a.SourceParams)
			if err != nil {
				return fi.ActionResult{}, err
			}
			for _, it := range a.Items {
				if _, err := h.Call(ctx, "mr#"+p.Kind+"#delete", it.Word); err != nil {
					return fi.ActionResult{}, err
				}
				s.hide(p.Kind, it.Word, time.Now())
			}
			return fi.ActionResult{Flags: fi.RefreshItems}, nil
		},
	}}
}
