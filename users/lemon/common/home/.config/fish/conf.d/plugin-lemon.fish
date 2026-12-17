function fish_prompt
  # Command status
  set -l last_status $status
  set -l lemon_status (set_color $fish_color_status)"> "

  test $last_status -ne 0 && set lemon_status (set_color $fish_color_error)"| $last_status > "

  # Command duration
  set -l lemon_cmd_dur
  if test $CMD_DURATION -gt 1000
    set -l secs (math -s 1 $CMD_DURATION/1000 % 60)
    set -l mins (math -s 0 $CMD_DURATION/60000 % 60)
    set -l hours (math -s 0 $CMD_DURATION/3600000)

    test $hours -gt 0 && set -a lemon_cmd_dur $hours"h "
    test $mins -gt 0 && set -a lemon_cmd_dur $mins"m "
    test $secs -gt 0 && set -a lemon_cmd_dur $secs"s"
    set -a lemon_cmd_dur " "
  end

  # Git
  set -l lemon_git (command git symbolic-ref --quiet --short HEAD 2>/dev/null || command git describe --tags --exact-match 2>/dev/null)
  if set -q lemon_git[1]
    set -l dirt 0
    set -l ahead 0
    set -l behind 0

    set dirt (command git status --porcelain | count)
    set ahead (command git rev-list --count @{u}..@)
    set behind (command git rev-list --count @..@{u})

    test $dirt -gt 0 && set -a lemon_git "*"
    test $ahead -gt 0 && set -a lemon_git " ↑$ahead"
    test $behind -gt 0 && set -a lemon_git " ↓$behind"
    set -a lemon_git " "
  end

  # PWD
  set -l lemon_pwd (prompt_pwd --full-length-dirs 3)
  set -a lemon_pwd " "

  # Nix shell
  # https://github.com/NixOS/nix/issues/6677
  set -l lemon_nix
  set -l lemon_shell 0
  set -q IN_NIX_SHELL && set lemon_shell 1
  string match -q "/nix/store/*" $PATH && set lemon_shell 1
  test $lemon_shell -eq 1 && set lemon_nix "nix "

  # SSH hostname
  set -l lemon_ssh
  set -q SSH_TTY && set lemon_ssh "$hostname "

  # Prompt
  string join "" -- (set_color $fish_color_host)$lemon_ssh(set_color --reset) (set_color --bold cyan)$lemon_nix(set_color --reset) (set_color $fish_color_valid_path)$lemon_pwd(set_color --reset) (set_color red)$lemon_git(set_color --reset) (set_color magenta)$lemon_cmd_dur(set_color --reset) $lemon_status(set_color --reset)
end

