// Command goda-fi-config is the goda-fi.vim configuration (a port of the
// former ddu.vim one). goda.vim builds it into stdpath('cache')/goda-fi.
package main

import (
	"github.com/Shougo/goda-fi-ext/ext/filter/matcherhidden"
	"github.com/Shougo/goda-fi-ext/ext/filter/matchersubstring"
	kindfile "github.com/Shougo/goda-fi-ext/ext/kind/file"
	"github.com/Shougo/goda-fi-ext/ext/source/buffer"
	"github.com/Shougo/goda-fi-ext/ext/source/file"
	"github.com/Shougo/goda-fi-ext/ext/source/filerec"
	"github.com/Shougo/goda-fi-ui-filer.vim/ui/filer"
	"github.com/Shougo/goda-fi.vim/fi"

	"goda-fi-config/mr"
)

func main() {
	b := fi.New()

	b.AddUI(filer.New(filer.Params{}))

	b.AddSource(file.New(file.Params{}))
	b.AddSource(filerec.New(filerec.Params{}))
	b.AddSource(buffer.New())
	b.AddSource(mr.New())

	b.AddFilter(matchersubstring.New(matchersubstring.Params{HighlightMatched: "Search"}))
	b.AddFilter(matcherhidden.New())

	b.AddKind(kindfile.New(kindfile.Params{}))

	b.PatchGlobal(fi.Options{
		UI:      "filer",
		Sources: fi.Sources("file"),
		SourceOptions: map[string]fi.SourceOptions{
			"_": {
				IgnoreCase: new(true),
				Matchers:   []string{"matchersubstring"},
			},
			"filerec": {
				Matchers: []string{"matchersubstring", "matcherhidden"},
			},
		},
		KindOptions: map[string]fi.KindOptions{
			"file": {DefaultAction: "open"},
		},
	})

	b.Main()
}
