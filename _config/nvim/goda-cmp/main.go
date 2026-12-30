// Command goda-cmp-config is the goda-cmp.vim configuration (a port of the
// former ddc.vim one). goda.vim builds it into stdpath('cache')/goda-cmp.
package main

import (
	"github.com/Shougo/goda-cmp-ext/ext/filter/converterremoveoverlap"
	"github.com/Shougo/goda-cmp-ext/ext/filter/matcherhead"
	"github.com/Shougo/goda-cmp-ext/ext/filter/matcherlength"
	"github.com/Shougo/goda-cmp-ext/ext/filter/sorterrank"
	"github.com/Shougo/goda-cmp-ext/ext/source/around"
	"github.com/Shougo/goda-cmp-ui-pum.vim/ext/ui/pum"
	"github.com/Shougo/goda-cmp.vim/cmp"
	"github.com/airRnot1106/goda-cmp-ext-nvimlsp.vim/ext/source/nvimlsp"
	"github.com/delphinus/goda-cmp-ext-dictionary.vim/ext/source/dictionary"
	"github.com/yoshphys/goda-cmp-ext-vsnip/ext/source/vsnip"
)

func main() {
	b := cmp.New()

	b.AddUI(pum.New())

	b.AddSource(around.New(around.Params{}))
	b.AddSource(nvimlsp.New(nvimlsp.Params{
		EnableResolveItem:        true,
		EnableAdditionalTextEdit: true,
	}))
	b.AddSource(vsnip.New())
	b.AddSource(dictionary.New(dictionary.Params{
		Paths: []string{"/usr/share/dict/words"},
	}))

	b.AddFilter(matcherhead.New(matcherhead.Params{}))
	b.AddFilter(matcherlength.New())
	b.AddFilter(sorterrank.New())
	b.AddFilter(converterremoveoverlap.New())

	b.PatchGlobal(cmp.Config{
		UI:              "pum",
		ContextFiletype: "treesitter",
		// nvimlsp first: of the items of the same word, only the first is kept,
		// and only that of the language server has its snippet and imports.
		Sources: []string{"nvimlsp", "around", "vsnip", "dictionary"},
		SourceOptions: map[string]cmp.SourceOption{
			"_": {
				Matchers:   []string{"matcherhead"},
				Sorters:    []string{"sorterrank"},
				Converters: []string{"converterremoveoverlap"},
				// ddc.vim's defaults (goda-cmp's are 1 and 100).
				MinAutoCompleteLength: new(2),
				MaxItems:              new(500),
			},
			"around": {
				Mark:     "A",
				Matchers: []string{"matcherhead", "matcherlength"},
			},
			"nvimlsp": {
				Mark:                   "lsp",
				IsVolatile:             new(true),
				ForceCompletionPattern: `\.\w*|:\w*|->\w*`,
			},
			"vsnip": {
				Mark: "vsnip",
				Dup:  "keep",
			},
			// The source gives the words in the case of what is typed.
			"dictionary": {
				Mark:       "D",
				IgnoreCase: new(true),
			},
		},
	})
	b.PatchFiletypes([]string{"vim", "toml"}, cmp.Config{
		Sources: []string{"around"},
	})

	b.Main()
}
