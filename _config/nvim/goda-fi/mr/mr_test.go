package mr

import (
	"slices"
	"testing"
	"time"

	"github.com/Shougo/goda-fi-ext/ext/kind/file"
	"github.com/Shougo/goda-fi.vim/fi"
)

func TestDecode(t *testing.T) {
	if p, err := decode(nil); err != nil || p.Kind != "mru" || p.Current {
		t.Errorf("defaults: %+v, %v", p, err)
	}
	if p, err := decode(fi.Params{"kind": "mrw", "current": true}); err != nil || p.Kind != "mrw" || !p.Current {
		t.Errorf("params: %+v, %v", p, err)
	}
	if _, err := decode(fi.Params{"kind": "x"}); err == nil {
		t.Error("an unknown kind is accepted")
	}
}

func TestItems(t *testing.T) {
	paths := []string{"/a/b/x", "/a/bc/y", "/a/b/..z", "/a/w"}
	words := func(items []fi.Item) (out []string) {
		for _, it := range items {
			out = append(out, it.Word)
		}
		return out
	}
	if got := words(items(paths, Params{Kind: "mru"}, "/a/b")); !slices.Equal(got, paths) {
		t.Errorf("all: %v", got)
	}
	want := []string{"/a/b/x", "/a/b/..z"}
	if got := words(items(paths, Params{Kind: "mru", Current: true}, "/a/b")); !slices.Equal(got, want) {
		t.Errorf("current: %v, want %v", got, want)
	}
	if d := items(paths, Params{Kind: "mrr"}, "/")[0].Action.(file.ActionData); !d.IsDirectory {
		t.Error("a repository is not a directory")
	}
}

func TestVisible(t *testing.T) {
	s := New().(*source)
	now := time.Now()
	paths := []string{"/a", "/b"}
	s.hide("mru", "/a", now)
	if got := s.visible(paths, "mru", now); !slices.Equal(got, []string{"/b"}) {
		t.Errorf("just deleted: %v", got)
	}
	if got := s.visible(paths, "mrw", now); !slices.Equal(got, paths) {
		t.Errorf("another kind: %v", got)
	}
	if got := s.visible(paths, "mru", now.Add(hideFor)); !slices.Equal(got, paths) {
		t.Errorf("recorded again later: %v", got)
	}
}
