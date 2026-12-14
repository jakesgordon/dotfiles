if status is-interactive

  #==============================================================================
  # COMMON VARIABLES
  #==============================================================================

  set -gx EDITOR nvim

  #==============================================================================
  # ADDITIONAL PATHS
  #==============================================================================

  if test -d "$HOME/.asdf/shims"
    fish_add_path -p "$HOME/.asdf/shims"
  end

  if test -d "$HOME/.local/bin"
    fish_add_path "$HOME/.local/bin"
  end

  if test -d "$HOME/.bun/bin"
    fish_add_path "$HOME/.bun/bin"
  end

  if test -d "$HOME/.npm-global/bin"
    fish_add_path "$HOME/.npm-global/bin"
  end

  if test -d "$HOME/.cargo/bin"
    fish_add_path "$HOME/.cargo/bin"
  end

  if test -d "$HOME/.dotnet/tools"
    fish_add_path "$HOME/.dotnet/tools"
  end

  if test -d "/usr/local/go/bin"
    fish_add_path "/usr/local/go/bin"
  end

  if test -d "$HOME/google-cloud-sdk"
    fish_add_path "$HOME/google-cloud-sdk/bin"
  end

  #==============================================================================
  # COMMON ALIASES
  #==============================================================================

  abbr v    'nvim'
  abbr vim  'nvim'
  abbr ca   'cursor-agent'
  abbr less 'less -r'
  abbr ps   'ps xawf'

  abbr vimvim   'nvim ~/.config/nvim/init.lua'
  abbr vimfish  'nvim ~/.config/fish/config.fish'
  abbr vimbash  'nvim ~/.bashrc'
  abbr ports    'sudo lsof -i -P -n'
  abbr ubuntu   'lsb_release -a'
  abbr kernel   'uname -r'
  abbr top      'btop'
  abbr prompt   "tide configure --auto --style=Lean --prompt_colors='True color' --show_time=No --lean_prompt_height='One line' --prompt_spacing=Compact --icons='Few icons' --transient=No"

  abbr ci        'cd ~/codeincomplete'
  abbr dot       'cd ~/.dotfiles'
  abbr provision 'cd ~/.provision'
  abbr rr        'cd ~/rubric'
  abbr ss        'cd ~/iks/scribble-server'
  abbr tt        'cd ~/iks/terminology'
  abbr dl        'cd ~/downloads'

  abbr c         'cd ~/cirtiq/platform'
  abbr ccq       'cd ~/cirtiq'
  abbr ccp       'cd ~/cirtiq/platform'
  abbr ccj       'cd ~/cirtiq/jake'
  abbr cce       'cd ~/cirtiq/extraction'
  abbr ccs       'cd ~/cirtiq/scenario'
  abbr ccg       'cd ~/cirtiq/gcp'
  abbr ccm       'cd ~/cirtiq/mlga'
  abbr cck       'cd ~/cirtiq/cks'

  #==============================================================================
  # LSD
  #==============================================================================

  if type -q lsd
    abbr ls 'lsd'
    abbr ll 'lsd -Al'
  end

  #==============================================================================
  # GIT
  #==============================================================================

  if type -q git
    abbr gs      'git status'
    abbr gc      'git commit'
    abbr gb      'git branch -a'
    abbr gbd     'git branch -d'
    abbr gbD     'git branch -D'
    abbr gl      'git log --graph --all --decorate'
    abbr gd      'git diff HEAD --color'
    abbr gp      'git pull -p'
    abbr gf      'git fetch'
    abbr gap     'git add -p'
    abbr gpush   'git push'
    abbr gcancel 'git reset --hard'
  end

  #==============================================================================
  # JUST
  #==============================================================================

  if type -q just
    abbr j   'just'
    abbr ji  'just install'
    abbr jd  'just dev'
    abbr js  'just start'
    abbr jb  'just build'
    abbr jt  'just test'
    abbr jl  'just lint'
    abbr jf  'just format'
    abbr jc  'just cover'
    abbr jp  'just prod'
    abbr jo  'just outdated'
    abbr jj  'just jake'
    abbr jn  'just nuke'
    abbr jdb 'just db'
  end

  #==============================================================================
  # NODE and BUN
  #==============================================================================

  if type -q npm
    abbr ni 'npm install'
    abbr nr 'npm run'
    abbr ns 'npm run start'
    abbr nb 'npm run build'
    abbr nt 'npm run test'
    abbr nl 'npm run lint'
    abbr nf 'npm run format'
  end

  if type -q pnpm
    abbr ppi 'pnpm install'
    abbr ppr 'pnpm run'
    abbr pps 'pnpm run start'
    abbr ppb 'pnpm run build'
    abbr ppp 'pnpm run prod'
    abbr ppt 'pnpm run test'
    abbr ppl 'pnpm run lint'
    abbr ppf 'pnpm run format'
    abbr ppc 'pnpm run cover'
    abbr ppd 'pnpm run db'
    abbr ppo 'pnpm outdated'
    abbr ppa 'pnpm audit'
  end

  if type -q bun
    abbr bi 'bun install'
    abbr br 'bun run'
    abbr bs 'bun run start'
    abbr bb 'bun run build'
    abbr bl 'bun run lint'
    abbr bc 'bun run cover'
    abbr bf 'bun run format'
    abbr bt 'bun test'
  end

  #==============================================================================
  # PYTHON
  #==============================================================================

  if type -q python
    abbr py  'python'
    abbr pss 'python -m http.server'
  end

  if type -q poetry
    abbr pr  'poetry run'
    abbr prp 'poetry run python'
    abbr prt 'poetry run pytest'
  end

  #==============================================================================
  # ELIXIR/MIX
  #==============================================================================

  if type -q mix
    abbr imix  'iex -S mix'
    abbr ms    'mix server'
    abbr mr    'mix run --no-halt'
    abbr md    'mix deps.get'
    abbr mi    'mix deps.get'
    abbr mt    'mix test'
    abbr mtw   'mix test.watch'
    abbr mb    'mix build'
    abbr mc    'mix compile'
    abbr ml    'mix lint'
    abbr mcov  'mix cover'
    abbr mcovd 'mix cover.detail'
    abbr mrdb  'mix resetdb'
    abbr mtdb  'mix testdb'
  end

  #==============================================================================
  # RUST
  #==============================================================================

  if type -q cargo
    abbr cb 'cargo build'
    abbr cr 'cargo run'
    abbr ct 'cargo test'
  end

  #==============================================================================
  # POSTGRES
  #==============================================================================

  if type -q pg_restore
    abbr pgr 'pg_restore --verbose --clean --no-acl --no-owner -h localhost'
  end

  #==============================================================================
  # DOCKER
  #==============================================================================

  if type -q docker-compose
    abbr dc 'docker-compose'
  end

  #==============================================================================
  # AWS ENVIRONMENT
  #==============================================================================

  if test -d "$HOME/.aws"
      if test -e "$HOME/.aws/aws_access_key"
          set -gx AWS_ACCESS_KEY (cat $HOME/.aws/aws_access_key)
      end
      if test -e "$HOME/.aws/aws_secret_key"
          set -gx AWS_SECRET_KEY (cat $HOME/.aws/aws_secret_key)
      end
  end


  #==============================================================================
  # FD and FZF
  #==============================================================================

  if type -q fdfind
      abbr fd 'fdfind'
  end

  if type -q fzf
      set -gx FZF_DEFAULT_COMMAND "fd --type f --hidden --follow --exclude .git"
      set -gx FZF_DEFAULT_OPTS ""
  end

  #==============================================================================
  # RIPGREP
  #==============================================================================

  if test -e "$HOME/.ripgreprc"
      set -gx RIPGREP_CONFIG_PATH "$HOME/.ripgreprc"
  end

  #==============================================================================
  # CWD MANAGEMENT
  #==============================================================================

  function __update_cwd --on-variable PWD
    echo $PWD > /tmp/fish_cwd_$USER
  end

  if test -f /tmp/fish_cwd_$USER
    cd (cat /tmp/fish_cwd_$USER)
  end

end
