# Cheatsheet

Discovery shortcuts (use these first):

- **In nvim**: press `<leader>` (Space) and wait — which-key lists every leader keymap;
  `<leader>?` shows buffer-local keys, `<leader>fk` fuzzy-searches all keymaps
- **In tmux**: `prefix + ?` lists every tmux binding
- **In any shell**: `cheat` (alias) or `prefix + h` (tmux popup) opens this file

---

## tmux

Prefix is `C-Space`.

### Sessions / windows / panes

| Key | Action |
|---|---|
| `prefix s` | **sesh** popup (tmux sessions + zoxide dirs + ~/.config/sesh/sesh.toml) |
| `prefix S` | plain tmux session picker (fallback) |
| `prefix d` | detach |
| `prefix c` | new window |
| `prefix ,` | rename window |
| `prefix 0-9` | jump to window N |
| `prefix w` | window picker |
| `prefix &` | kill window |
| `M-H` / `M-L` | prev/next window (no prefix) |
| `prefix "` | split horizontal (keeps cwd) |
| `prefix %` | split vertical (keeps cwd) |
| `prefix arrow` | move between panes |
| `prefix z` | zoom/unzoom pane |
| `prefix space` | cycle pane layout |
| `prefix x` | kill pane |
| `prefix { } ` | swap pane prev/next |
| `prefix r` | reload `~/.tmux.conf` |
| `prefix h` | open this cheatsheet |

### Copy mode (vi keys)

| Key | Action |
|---|---|
| `prefix [` | enter copy mode |
| `v` | begin selection |
| `C-v` | toggle rectangle selection |
| `y` | copy + exit |
| `q` | exit |
| `/` `?` | search forward / back |

---

## herdr (AI agent workspaces)

Prefix is `C-Space` (same as tmux). Press it twice to send a literal `C-Space`
to the pane. Config: `~/.config/herdr/config.toml`. `herdr` launches or attaches
to the persistent session.

| Key | Action |
|---|---|
| `prefix ?` | help / all keybinds |
| `prefix q` | detach |
| `prefix w` | workspace picker |
| `prefix g` | goto (navigate mode) |
| `prefix N` | new workspace |
| `prefix G` | new git worktree workspace |
| `prefix D` | close workspace |
| `prefix c` | new tab |
| `prefix 1-9` | jump to tab N |
| `prefix p` / `prefix n` | prev / next tab |
| `prefix X` | close tab |
| `prefix v` / `prefix -` | split vertical / horizontal |
| `prefix h/j/k/l` | move between panes |
| `prefix Tab` | cycle panes |
| `prefix z` | zoom pane |
| `prefix r` | resize mode |
| `prefix x` | close pane |
| `prefix e` | edit scrollback in $EDITOR |
| `prefix b` | toggle sidebar |
| `prefix s` | settings |
| `prefix R` | reload config |
| `prefix M-g` | lazygit popup (custom) |
| `C-h/j/k/l` | move between panes, seamless with nvim splits (vim-herdr-navigation plugin) |
| `prefix M-r` | reviewr: toggle agent-diff review pane (plugin) |

Plugins (`herdr plugin list`): vim-herdr-navigation, herdr-automatic-rename
(tabs auto-named after the running command / agent task, `[N]` jump prefixes),
reviewr.

### reviewr (inside the pane)

| Key | Action |
|---|---|
| `j` / `k` | move through changed files / diff |
| `]` / `[` | next / prev hunk |
| `Tab` | switch navigator ↔ diff |
| `u` / `b` / `t` | scope: uncommitted / branch / last agent turn |
| `v` then `j`/`k` | select lines |
| `c` | comment on selection |
| `s` | send all comments to the agent's input |
| `e` | open file at line in nvim |
| `1` / `2` / `3` | tabs: changes / all files / PR |
| `?` | all keys |
| `q` | quit |

---

## zsh / shell

### Modern CLI aliases

| Alias | Command |
|---|---|
| `g` | `git` |
| `ll` | `eza -la --icons --git` |
| `tree` | `eza --tree --icons` |
| `lg` | `lazygit` |
| `vim` | `nvim` |
| `..` `...` `....` | `cd ..` / `../..` / `../../..` |
| `cheat` | open this cheatsheet |

### Built-in zsh tricks

| Key / cmd | Action |
|---|---|
| `Esc Esc` | toggle `sudo` prefix on current line |
| `cd -<Tab>` | jump to recent dir (AUTO_PUSHD) |
| bare `path/` | implicit `cd` (AUTO_CD) |
| `Tab` on `.foo` | dotfile completion (GLOB_DOTS) |

### zoxide (smarter cd)

| Cmd | Action |
|---|---|
| `z foo` | jump to most-frecent dir matching `foo` |
| `zi` | interactive picker (fzf) |
| `z ..` | parent |
| `z -` | previous dir |

### direnv

| Cmd | Action |
|---|---|
| `direnv allow` | trust `.envrc` in current dir |
| `direnv reload` | re-evaluate `.envrc` |
| `direnv edit` | edit `.envrc` and auto-allow |

---

## fzf (shell)

| Key | Action |
|---|---|
| `C-t` | insert file path (preview via bat) |
| `C-r` | search shell history |
| `M-c` | cd into dir |
| `**<Tab>` | trigger fzf completion (e.g. `vim **<Tab>`) |

### Inside any fzf prompt

| Key | Action |
|---|---|
| `C-j` `C-k` | next / prev |
| `Tab` | multi-select |
| `C-/` | toggle preview |
| `C-y` | copy selection |

### fzf-git (`C-g` prefix)

| Key | Action |
|---|---|
| `C-g C-f` | files |
| `C-g C-b` | branches |
| `C-g C-t` | tags |
| `C-g C-r` | remotes |
| `C-g C-h` | commit hashes |
| `C-g C-s` | stashes |
| `C-g C-l` | reflog |
| `C-g C-w` | worktrees |
| `C-g C-e` | each-ref |

---

## nvim — leader groups

Leader is `<Space>`. Press leader and wait to see groups (which-key).

| Group | Meaning |
|---|---|
| `<leader>c` | +multicursor |
| `<leader>d` | +diagnostics |
| `<leader>f` | +find |
| `<leader>g` | +git |
| `<leader>h` | +hunk |
| `<leader>j` | +harpoon |
| `<leader>l` | +symbols / lsp |
| `<leader>n` / `<leader>p` | +swap next / prev |
| `<leader>r` | +restart |
| `<leader>s` | +search/replace |
| `<leader>t` | +toggle |
| `gr` | +lsp (nvim 0.11 built-ins) |

### General

| Key | Action |
|---|---|
| `<leader>w` / `C-s` | save |
| `<leader>q` | quit |
| `<leader>x` | delete buffer (keeps window) |
| `<leader>e` / `-` | oil file explorer at current file's dir |
| `<leader>E` | oil file explorer at cwd |
| `<leader>o` | symbol outline (aerial) |
| `<leader>tw` | trim trailing whitespace |
| `<leader>tq` | toggle editable quickfix (quicker) |
| `<Esc>` | clear search highlight |
| `C-h/j/k/l` | window nav (crosses into herdr panes at an edge) |
| `M-j` / `M-k` | move line / selection down / up |
| `v < / >` | indent + reselect |
| `q` | close help / quickfix / man windows |

### Find (fzf-lua)

| Key | Action |
|---|---|
| `<leader>ff` | find files |
| `<leader>fg` | live grep |
| `<leader>fb` | buffers |
| `<leader>fh` | help tags |
| `<leader>fk` | keymaps |
| `<leader>ft` | TODO / FIXME comments |
| `<leader>gb` | git branches |
| `<leader>gc` | git commits |
| `<leader>gs` | git status (changed files) |
| `<leader>gg` | lazygit (floating terminal) |

### Search / replace (grug-far)

| Key | Action |
|---|---|
| `<leader>sr` | project search/replace |
| `<leader>sw` | search/replace word under cursor |

### Flash (jump)

| Key | Action |
|---|---|
| `s` | jump to label (normal / visual / operator) |
| `<C-space>` | treesitter node selection (expand with repeated labels) |
| `r` (operator-pending) | remote operation, e.g. `yr` + label |

### LSP

| Key | Action |
|---|---|
| `K` | hover docs |
| `gd` | definitions (fzf) |
| `gD` | declarations (fzf) |
| `grr` | references (fzf list) |
| `gri` | implementations (fzf list) |
| `grt` | type definitions (fzf list) |
| `grn` | rename symbol |
| `gra` | code actions |
| `gO` | document symbols (built-in) |
| `<C-W>d` | diagnostic float |
| `<leader>ls` / `<leader>lS` | document / workspace symbols (fzf) |
| `<leader>D` | buffer diagnostics (fzf) |
| `<leader>dw` | workspace diagnostics (fzf) |
| `<leader>lf` | format buffer (conform) |
| `<leader>lh` | switch source/header (clangd) |
| `<leader>th` | toggle inlay hints |
| `<leader>rs` | restart LSP |

### Diagnostics navigation

| Key | Action |
|---|---|
| `]d` / `[d` | next / prev diagnostic |
| `<leader>tt` | Trouble — diagnostics view |

### Git hunks (gitsigns)

| Key | Action |
|---|---|
| `]h` / `[h` | next / prev hunk |
| `<leader>hp` | preview hunk |
| `<leader>hs` | stage / unstage hunk (or visual range) |
| `<leader>hr` | reset hunk (or visual range) |
| `<leader>hS` | stage buffer |
| `<leader>hR` | reset buffer |
| `<leader>hb` | blame line (full) |
| `<leader>hd` | diff this |
| `<leader>td` | toggle deleted lines |

### Harpoon

| Key | Action |
|---|---|
| `<leader>ja` | add current file |
| `<leader>jj` | quick menu |
| `<leader>1`–`<leader>4` | jump to slot N |

### Multicursor

| Key | Action |
|---|---|
| `C-Up` / `C-Down` | add cursor above / below |
| `<leader>cn` / `<leader>cN` | add cursor at next / prev match of word |
| `<leader>cs` | skip next match |
| `<leader>cA` | add cursors at all matches |
| `<leader>cx` | delete cursor (while active) |
| `<Left>` / `<Right>` | cycle main cursor (while active) |
| `<Esc>` | clear cursors (while active) |

### Treesitter — text objects (visual/operator, e.g. `va=`, `dim`)

| Key | Region |
|---|---|
| `a=` `i=` | assignment outer / inner |
| `l=` `r=` | assignment LHS / RHS |
| `aa` `ia` | parameter / argument |
| `af` `if` | function call |
| `am` `im` | method / function definition |
| `ac` `ic` | class |
| `ai` `ii` | conditional |
| `al` `il` | loop |

### Treesitter — motions

| Key | Target |
|---|---|
| `]f` `[f` | function call start |
| `]F` `[F` | function call end |
| `]m` `[m` | function def start |
| `]M` `[M` | function def end |
| `]c` `[c` | class start |
| `]C` `[C` | class end |
| `]i` `[i` | conditional start |
| `]I` `[I` | conditional end |
| `]l` `[l` | loop start |
| `]L` `[L` | loop end |
| `]s` | scope |
| `]z` | fold |

### Treesitter — swap

| Key | Action |
|---|---|
| `<leader>na` / `<leader>pa` | swap parameter next / prev |
| `<leader>nm` / `<leader>pm` | swap function next / prev |

### nvim-surround

| Key | Action |
|---|---|
| `ys{motion}{char}` | add surround (e.g. `ysiw"` wraps word in `"`) |
| `ds{char}` | delete surround |
| `cs{old}{new}` | change surround |
| `S{char}` (visual) | surround selection |

### blink.cmp (completion, in insert mode)

| Key | Action |
|---|---|
| `<C-Space>` | show completion |
| `<C-j>` `<C-k>` | next / prev item |
| `<C-b>` `<C-f>` | scroll docs |
| `<CR>` | accept |
| `<C-e>` | cancel |

---

## Built-in vim niceties worth remembering

| Key | Action |
|---|---|
| `.` | repeat last change |
| `*` `#` | search word under cursor (forward / back) |
| `%` | jump to matching bracket |
| `g;` `g,` | jump to last edit / forward |
| `''` | jump to last position in file |
| `<C-o>` `<C-i>` | jump list back / forward |
| `q{a-z}` … `q` | record macro to register |
| `@a` | replay macro `a` |
| `ciw` `daw` | change inner word / delete around word |
| `:%s/foo/bar/g` | replace (live preview via `inccommand=split`) |
| `[b` `]b` | prev / next buffer (built-in nvim 0.11) |
| `[d` `]d` | prev / next diagnostic |
| `[q` `]q` | prev / next quickfix |

---

## git aliases (`~/.gitconfig`)

| Alias | Expands to |
|---|---|
| `git s` | `status -sb` |
| `git co` | `checkout` |
| `git cb` | `checkout -b` |
| `git lg` | `log --oneline --graph --decorate -20` |
| `git unstage` | `reset HEAD --` |
| `git last` | `log -1 HEAD --stat` |

Modern defaults set: `pull.rebase`, `push.autoSetupRemote`, `fetch.prune`,
`rerere.enabled`, `branch.sort=-committerdate`, `diff.algorithm=histogram`,
`rebase.autosquash`. So `git pull` rebases, `git push` auto-tracks, fixup
commits auto-squash, conflict resolutions are remembered.
