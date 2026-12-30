ASDF_VIM_CONFIG="--with-tlib=ncurses --with-compiledby=asdf --enable-multibyte --enable-cscope --enable-terminal --enable-perlinterp --enable-rubyinterp --enable-python3interp --enable-luainterp --enable-gui=gtk3"

# --- Pinned versions (managed by Renovate in Phase C) ---
# renovate: datasource=github-releases depName=asdf-vm/asdf
ASDF_VERSION := v0.20.3
# SHA256 of asdf-$(ASDF_VERSION)-linux-amd64.tar.gz from GitHub release assets.
# Must be updated together with ASDF_VERSION.
ASDF_SHA256 := 25b1521a800d1f6b4428666e17bea39e6f6775823b0713695a884b0589ccab13

# renovate: datasource=github-releases depName=astral-sh/uv
UV_VERSION := 0.14.0
# SHA256 of uv-x86_64-unknown-linux-gnu.tar.gz from GitHub release assets.
# Must be updated together with UV_VERSION.
UV_SHA256 := 5ef099434875a9c9178db4c6d058b829f9b0619aaf9258ee38dec848acc216b9

# renovate: datasource=github-releases depName=rust-lang/rustup
RUSTUP_VERSION := 1.29.0
# SHA256 of rustup-init for x86_64-unknown-linux-gnu, fetched from
# https://static.rust-lang.org/rustup/archive/$(RUSTUP_VERSION)/x86_64-unknown-linux-gnu/rustup-init.sha256
# Must be updated together with RUSTUP_VERSION.
RUSTUP_INIT_SHA256 := 4acc9acc76d5079515b46346a485974457b5a79893cfb01112423c89aeb5aa10

# renovate: datasource=github-releases depName=UltimateHackingKeyboard/agent
UHK_AGENT_VERSION := v11.0.0
# SHA256 of UHK.Agent-<version without v>-linux-x86_64.AppImage from GitHub release assets.
# Must be updated together with UHK_AGENT_VERSION.
UHK_AGENT_SHA256 := 75e71dc0690dfddec0e0a35b4222a85a26740821714c3f85e2e90f5b1c364779
UHK_AGENT_APPIMAGE := $(HOME)/bin/UHK.Agent.AppImage

# renovate: datasource=go depName=golang.org/x/tools
GOIMPORTS_VERSION := v0.54.0
# renovate: datasource=go depName=golang.org/x/tools/gopls
GOPLS_VERSION := v0.25.0
# renovate: datasource=go depName=github.com/rhysd/actionlint
ACTIONLINT_VERSION := v1.7.12
# renovate: datasource=go depName=github.com/go-task/task/v3
TASK_VERSION := v3.55.0
# NOTE: on a major-version bump, also update the /v3 segment in go_tool_install below.
# renovate: datasource=go depName=github.com/suzuki-shunsuke/pinact/v3
PINACT_VERSION := v3.10.1
# renovate: datasource=go depName=github.com/derailed/k9s
K9S_VERSION := v0.60.0
# renovate: datasource=go depName=github.com/hashicorp/terraform-ls
TERRAFORM_LS_VERSION := v0.39.1

# NOTE: on a major-version bump, also update the /v2 segment in go_tool_install below.
# renovate: datasource=go depName=github.com/golangci/golangci-lint/v2
GOLANGCI_LINT_VERSION := v2.16.0

# renovate: datasource=go depName=github.com/klauspost/asmfmt
ASMFMT_VERSION := v1.3.2
# NOTE: on a major-version bump, also update the /v2 segment in go_tool_install below.
# renovate: datasource=go depName=github.com/google/go-licenses/v2
GO_LICENSES_VERSION := v2.0.1
# renovate: datasource=go depName=github.com/x-motemen/gore
GORE_VERSION := v0.7.0
# NOTE: on a major-version bump, also update the /v2 segment in go_tool_install below.
# renovate: datasource=go depName=github.com/evilmartians/lefthook/v2
LEFTHOOK_VERSION := v2.3.3
# renovate: datasource=go depName=github.com/Shougo/ng
NG_VERSION := v0.18.6
# renovate: datasource=go depName=github.com/k1LoW/tbls
TBLS_VERSION := v1.98.0

# schachmat/wego has no release tags; pin to a commit SHA on master.
# renovate: datasource=git-refs depName=https://github.com/schachmat/wego branch=master
WEGO_SHA := 14b1e3643badf55963df2889aacd31094a13ac99

# renovate: datasource=crate depName=mcat
MCAT_VERSION := 0.7.0

# renovate: datasource=crate depName=xremap
XREMAP_VERSION := 0.15.21

# SHA256 of https://claude.ai/install.sh. Anthropic updates the installer in-place;
# on mismatch, review the new script and bump this SHA.
CLAUDE_INSTALL_SCRIPT_SHA256 := b315b46925a9bfb9422f2503dd5aa649f680832f4c076b22d87c39d578c3d830

# tani/vim-jetpack has no release tags; pin to a commit SHA on main.
# renovate: datasource=git-refs depName=https://github.com/tani/vim-jetpack branch=main
VIM_JETPACK_SHA := 56558f41c2148120b94526e5c8e46f172864b990

# SakanaAI/fugu has no release tags; pin ~/.fugu to a reviewed commit on main.
# This replaces the upstream `curl -fsSL https://sakana.ai/fugu/install | bash`
# bootstrap, which clones main unpinned and then runs scripts/ from it.
# Run `make fugu_diff` and read the scripts/ + configs/ changes before bumping.
# renovate: datasource=git-refs depName=https://github.com/SakanaAI/fugu branch=main
FUGU_SHA := 981a4dec601a2be7d4a925a6bba435543a3066a8
FUGU_HOME := $(HOME)/.fugu
FUGU_REPO_URL := https://github.com/SakanaAI/fugu.git

# renovate: datasource=pypi depName=flake8
FLAKE8_VERSION := 7.5.0
# renovate: datasource=pypi depName=mysql-mcp-server
MYSQL_MCP_SERVER_VERSION := 0.5.1
# renovate: datasource=pypi depName=pyaigis
PYAIGIS_VERSION := 2.0.1
# renovate: datasource=pypi depName=pyright
PYRIGHT_VERSION := 1.1.414

.PHONY: update init git neovim gtk3 tmux tool_update tool_install go_tool_install cargo_tool_install npm_tool_install lsp_update lsp_install asdf asdf_plugin asdf_install asdf_update skkdic jetpack test clean all ssh_init ssh_agent bin_init neovim_init claude_install uv_install rustup_install fugu_fetch fugu_diff claude_fugu_install codex_fugu_install codex_fugu_dry_run deb_check uhk_agent_install

update: asdf_update asdf_install tool_update deb_check
#	vim -N -u ~/.vimrc -c "try | call dein#update() | finally | qall! | endtry" -U NONE -i NONE -V1 -e -s || echo ''

init: asdf git ssh_init bin_init neovim_init
	ln -fs ~/lib/Settings/.[A-Z0-9a-z]* ~/
	rm ~/.git ~/.gitignore
	cp ~/lib/Settings/sample/.zshenv ~
	cp ~/lib/Settings/sample/.zshrc ~

ssh_init:
	[ -e ~/.ssh ] || mkdir -m=700 ~/.ssh
	touch ~/.ssh/config
	chmod 600 ~/.ssh/config

ssh_agent:
	systemctl --user enable --now ssh-agent.socket

bin_init:
	mkdir -p ~/bin
	ln -fs ~/lib/Settings/bin/* ~/bin/

neovim_init:
	mkdir -p ~/.config/nvim
	ln -fs ~/lib/Settings/_config/nvim/init.lua ~/.config/nvim/init.lua
	ln -fs ~/lib/Settings/_config/nvim/lua ~/.config/nvim/lua
	ln -fs ~/lib/Settings/_config/nvim/after ~/.config/nvim/after
	ln -fs ~/lib/Settings/_config/vsnip ~/.config/vsnip
	ln -fs ~/lib/Settings/_config/nvim/jetpack.toml ~/.config/nvim/jetpack.toml
	ln -fns ~/lib/Settings/_config/nvim/goda-cmp ~/.config/nvim/goda-cmp
	ln -fns ~/lib/Settings/_config/nvim/goda-fi ~/.config/nvim/goda-fi

uv_init:
	mkdir -p ~/.config/uv
	ln -fs ~/lib/Settings/_config/uv/uv.toml ~/.config/uv/uv.toml

git:
	mkdir -p ~/.config/git
	ln -fs ~/lib/Settings/_config/git/* ~/.config/git/
	git config --global commit.template ~/.config/git/message

neovim:
	gem install --user neovim

gtk3:
	gsettings set org.gnome.desktop.interface gtk-key-theme "Emacs"
	gsettings set org.gnome.desktop.interface gtk-enable-primary-paste true

# tmux:
# 	git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

tool_update: tool_install
	claude update
	uv self update
	rustup self update

# Report whether manually installed .debs (Slack, Dropbox, Docker Desktop,
# GitHub CLI) are up to date. Fails when an update is pending or the check itself fails.
deb_check:
	$(CURDIR)/bin/check-deb-updates

tool_install: lsp_update go_tool_install cargo_tool_install npm_tool_install
	pipx install flake8==$(FLAKE8_VERSION) --force
	pipx install mysql-mcp-server==$(MYSQL_MCP_SERVER_VERSION) --force
	uv tool install --force pyaigis@$(PYAIGIS_VERSION)

claude_install:
	tmp=$$(mktemp) && \
		curl -fsSL -o $$tmp https://claude.ai/install.sh && \
		echo "$(CLAUDE_INSTALL_SCRIPT_SHA256)  $$tmp" | sha256sum -c - && \
		bash $$tmp && \
		rm -f $$tmp

# Pin the fugu clone to FUGU_SHA. The commit SHA is the integrity check: git verifies
# object hashes, so a rewritten upstream main cannot satisfy this checkout.
fugu_fetch:
	[ -d $(FUGU_HOME)/.git ] || git clone --quiet $(FUGU_REPO_URL) $(FUGU_HOME)
	git -C $(FUGU_HOME) fetch --quiet origin
	git -C $(FUGU_HOME) checkout --quiet --detach $(FUGU_SHA)
	test "$$(git -C $(FUGU_HOME) rev-parse HEAD)" = "$(FUGU_SHA)"

# Review what a FUGU_SHA bump would pull in. These files run with your privileges.
fugu_diff:
	git -C $(FUGU_HOME) fetch --quiet origin main
	git -C $(FUGU_HOME) log --oneline $(FUGU_SHA)..origin/main
	git -C $(FUGU_HOME) diff $(FUGU_SHA)..origin/main -- scripts/ configs/

# claude-fugu is a self-contained launcher: it exports ANTHROPIC_BASE_URL /
# ANTHROPIC_AUTH_TOKEN / model names and execs claude. Copy it directly rather than
# running scripts/install-claude.sh, whose only extra job is prompting for the key
# (already stored 0600 in ~/.claude/.fugu-env).
claude_fugu_install: fugu_fetch
	install -m 755 $(FUGU_HOME)/scripts/claude-fugu $(HOME)/.local/bin/claude-fugu

# Deploy the fugu config bundle + codex-fugu launcher WITHOUT letting fugu touch the
# Codex binary. @openai/codex is pinned in .default-npm-packages and owned by Renovate;
# fugu's own installer would `curl | sh` the openai/codex release installer (no checksum,
# with a fallback to the unpinned latest one) and can downgrade you to the bundle's target.
#
# Passing the *installed* version as FUGU_PINNED_VERSION makes ensure_codex_version()
# short-circuit on "already installed" before it can download anything. FUGU_FORCE=1 then
# only lifts deploy_gate_ok(), which otherwise refuses to write configs when Codex is
# newer than the bundle's BUNDLE_CODEX_VERSION.
FUGU_INSTALL_ENV = FUGU_PINNED_VERSION="$$ver" FUGU_FORCE=1

codex_fugu_install: fugu_fetch
	ver=$$(codex --version 2>/dev/null | awk '{print $$2}'); \
	    [ -n "$$ver" ] || { echo "codex --version unreadable; refusing to run fugu installer" >&2; exit 1; }; \
	    $(FUGU_INSTALL_ENV) bash $(FUGU_HOME)/scripts/install.sh

# Same, but resolve + print intended actions only. Run this first after a FUGU_SHA bump.
codex_fugu_dry_run: fugu_fetch
	ver=$$(codex --version 2>/dev/null | awk '{print $$2}'); \
	    [ -n "$$ver" ] || { echo "codex --version unreadable; refusing to run fugu installer" >&2; exit 1; }; \
	    $(FUGU_INSTALL_ENV) FUGU_DRY_RUN=1 bash $(FUGU_HOME)/scripts/install.sh

uv_install:
	curl -fLo /tmp/uv-$(UV_VERSION).tar.gz \
	    https://github.com/astral-sh/uv/releases/download/$(UV_VERSION)/uv-x86_64-unknown-linux-gnu.tar.gz
	echo "$(UV_SHA256)  /tmp/uv-$(UV_VERSION).tar.gz" | sha256sum -c
	mkdir -p $(HOME)/.local/bin
	tar -xzf /tmp/uv-$(UV_VERSION).tar.gz -C /tmp uv-x86_64-unknown-linux-gnu/uv uv-x86_64-unknown-linux-gnu/uvx
	install -m 755 /tmp/uv-x86_64-unknown-linux-gnu/uv $(HOME)/.local/bin/uv
	install -m 755 /tmp/uv-x86_64-unknown-linux-gnu/uvx $(HOME)/.local/bin/uvx
	rm -rf /tmp/uv-$(UV_VERSION).tar.gz /tmp/uv-x86_64-unknown-linux-gnu

uhk_agent_install:
	curl -fLo /tmp/UHK.Agent-$(UHK_AGENT_VERSION).AppImage \
	    https://github.com/UltimateHackingKeyboard/agent/releases/download/$(UHK_AGENT_VERSION)/UHK.Agent-$(UHK_AGENT_VERSION:v%=%)-linux-x86_64.AppImage
	echo "$(UHK_AGENT_SHA256)  /tmp/UHK.Agent-$(UHK_AGENT_VERSION).AppImage" | sha256sum -c
	mkdir -p $(HOME)/bin $(HOME)/.local/share/applications
	install -m 755 /tmp/UHK.Agent-$(UHK_AGENT_VERSION).AppImage $(UHK_AGENT_APPIMAGE)
	rm -f /tmp/UHK.Agent-$(UHK_AGENT_VERSION).AppImage
	printf '%s\n' '[Desktop Entry]' 'Type=Application' 'Name=UHK Agent' \
	    'Exec="$(UHK_AGENT_APPIMAGE)" %U' 'TryExec=$(UHK_AGENT_APPIMAGE)' \
	    'Icon=appimagekit-uhk-agent' 'Categories=Utility;' \
	    > $(HOME)/.local/share/applications/appimagekit-uhk-agent.desktop

rustup_install:
	curl -fLo /tmp/rustup-init-$(RUSTUP_VERSION) \
	    https://static.rust-lang.org/rustup/archive/$(RUSTUP_VERSION)/x86_64-unknown-linux-gnu/rustup-init
	echo "$(RUSTUP_INIT_SHA256)  /tmp/rustup-init-$(RUSTUP_VERSION)" | sha256sum -c
	chmod +x /tmp/rustup-init-$(RUSTUP_VERSION)
	/tmp/rustup-init-$(RUSTUP_VERSION) -y --no-modify-path --default-toolchain stable
	rm -f /tmp/rustup-init-$(RUSTUP_VERSION)

go_tool_install:
	go install golang.org/x/tools/cmd/goimports@$(GOIMPORTS_VERSION)
	go install golang.org/x/tools/gopls@$(GOPLS_VERSION)
	go install github.com/rhysd/actionlint/cmd/actionlint@$(ACTIONLINT_VERSION)
	go install github.com/go-task/task/v3/cmd/task@$(TASK_VERSION)
	go install github.com/suzuki-shunsuke/pinact/v3/cmd/pinact@$(PINACT_VERSION)
	go install github.com/derailed/k9s@$(K9S_VERSION)
	go install github.com/hashicorp/terraform-ls@$(TERRAFORM_LS_VERSION)
	go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@$(GOLANGCI_LINT_VERSION)
	go install github.com/klauspost/asmfmt/cmd/asmfmt@$(ASMFMT_VERSION)
	go install github.com/google/go-licenses/v2@$(GO_LICENSES_VERSION)
	go install github.com/x-motemen/gore/cmd/gore@$(GORE_VERSION)
	go install github.com/evilmartians/lefthook/v2@$(LEFTHOOK_VERSION)
	@if pkg-config --exists sdl3 freetype2 fontconfig 2>/dev/null; then \
		echo go install github.com/Shougo/ng/cmd/ng@$(NG_VERSION); \
		go install github.com/Shougo/ng/cmd/ng@$(NG_VERSION); \
	else \
		echo 'skip github.com/Shougo/ng: sdl3, freetype2 or fontconfig (pkg-config) not found'; \
	fi
	go install github.com/k1LoW/tbls@$(TBLS_VERSION)
	go install github.com/schachmat/wego@$(WEGO_SHA)
	asdf reshim golang

cargo_tool_install:
	cargo install mcat --version $(MCAT_VERSION) --locked
	cargo install xremap --version $(XREMAP_VERSION) --locked --features wlroots

# Sync global npm packages to the versions pinned in .default-npm-packages.
# asdf-nodejs only installs that list when a new Node.js version is installed.
# Not `npm update -g`: it ignores these pins. -r: a bare `npm install -g` would
# install the current directory.
npm_tool_install:
	grep -vE '^[[:space:]]*(#|$$)' $(CURDIR)/.default-npm-packages | xargs -r npm install -g
	asdf reshim nodejs

# npm-based language servers are pinned in .default-npm-packages (npm_tool_install).
lsp_update:
	pipx install pyright==$(PYRIGHT_VERSION) --force

lsp_install:
	pipx install pyright==$(PYRIGHT_VERSION)

asdf:
	curl -fLo /tmp/asdf-$(ASDF_VERSION).tar.gz \
	    https://github.com/asdf-vm/asdf/releases/download/$(ASDF_VERSION)/asdf-$(ASDF_VERSION)-linux-amd64.tar.gz
	echo "$(ASDF_SHA256)  /tmp/asdf-$(ASDF_VERSION).tar.gz" | sha256sum -c
	mkdir -p $(HOME)/.local/bin
	tar -xzf /tmp/asdf-$(ASDF_VERSION).tar.gz -C /tmp asdf
	install -m 755 /tmp/asdf $(HOME)/.local/bin/asdf
	rm -f /tmp/asdf-$(ASDF_VERSION).tar.gz /tmp/asdf

asdf_plugin:
	asdf plugin add terraform
	asdf plugin add zig
	asdf plugin add neovim
	asdf plugin add deno https://github.com/asdf-community/asdf-deno.git
	asdf plugin add nim https://github.com/asdf-community/asdf-nim
	asdf plugin add hadolint https://github.com/looztra/asdf-hadolint
	asdf plugin add golang https://github.com/kennyp/asdf-golang.git
	asdf plugin add hugo
	asdf plugin add fzf https://github.com/kompiro/asdf-fzf.git
	asdf plugin add nodejs
	asdf plugin add kubectl
	asdf plugin add mkcert https://github.com/salasrod/asdf-mkcert
	asdf plugin add gcloud https://github.com/jthegedus/asdf-gcloud

asdf_install:
	asdf install

asdf_update:
	asdf plugin update --all

SKKDIC_DIR=/usr/share/skk
MY_SKKDIC=~/.local/share/skk/SKK-JISYO.my
TMP_EUC_SKKDIC=/tmp/SKK-JISYO.euc-jisx0213
TMP_UTF8_SKKDIC=/tmp/SKK-JISYO.utf8
TMP_JAWII_SKKDIC=/tmp/SKK-JISYO.jawiki
# original: https://github.com/eidera/skktools/blob/47de7074952e3374d21b33a02319ceb1cdc986dc/scripts/run.bash
skkdic:
	skkdic-expr2 \
		${SKKDIC_DIR}/SKK-JISYO.L + \
		${SKKDIC_DIR}/SKK-JISYO.geo + \
		${SKKDIC_DIR}/SKK-JISYO.jinmei + \
		${SKKDIC_DIR}/SKK-JISYO.propernoun + \
		${SKKDIC_DIR}/SKK-JISYO.station + \
		> ${TMP_EUC_SKKDIC}

	iconv -f euc-jisx0213 -t utf8 ${TMP_EUC_SKKDIC} > ${TMP_UTF8_SKKDIC}
	# curl https://raw.githubusercontent.com/tokuhirom/jawiki-kana-kanji-dict/master/SKK-JISYO.jawiki -o ${TMP_JAWII_SKKDIC}
	mkdir -p ~/.local/share/skk
	rm -f ${MY_SKKDIC}
	echo ';; -*- coding: utf-8 -*-'  > ${MY_SKKDIC}
	# skkdic-expr2 ${TMP_UTF8_SKKDIC} ${TMP_JAWII_SKKDIC} >> ${MY_SKKDIC}
	cat ${TMP_UTF8_SKKDIC} >> ${MY_SKKDIC}
	rm -f ${TMP_EUC_SKKDIC} ${TMP_UTF8_SKKDIC} ${TMP_JAWII_SKKDIC}

jetpack:
	curl -fLo ~/.local/share/nvim/site/pack/jetpack/opt/vim-jetpack/plugin/jetpack.vim --create-dirs https://raw.githubusercontent.com/tani/vim-jetpack/$(VIM_JETPACK_SHA)/plugin/jetpack.vim
