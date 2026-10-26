#!/usr/bin/env zsh

# ------------------------------------------------------------------------------
#
# Pure - A minimal and beautiful theme for oh-my-zsh
#
# Based on the custom Zsh-prompt of the same name by Sindre Sorhus. A huge
# thanks goes out to him for designing the fantastic Pure prompt in the first
# place! I'd also like to thank Julien Nicoulaud for his "nicoulaj" theme from
# which I've borrowed both some ideas and some actual code. You can find out
# more about both of these fantastic two people here:
#
# Sindre Sorhus
#   Github:   https://github.com/sindresorhus
#   Twitter:  https://twitter.com/sindresorhus
#
# Julien Nicoulaud
#   Github:   https://github.com/nicoulaj
#   Twitter:  https://twitter.com/nicoulaj
#
# ------------------------------------------------------------------------------

# Set required options
#
setopt prompt_subst

# Load required modules
#

# Fastest possible way to check if repo is dirty
#
#git_dirty() {
    ## Check if we're in a git repo
    #command git rev-parse --is-inside-work-tree &>/dev/null || return
    ## Check if it's dirty
    #command git diff --quiet --ignore-submodules HEAD &>/dev/null; [ $? -eq 1 ] && echo "*"
#}

# Display information about the current repository
#
#repo_information() {
    #echo "%F{blue}${vcs_info_msg_0_%%/.} %F{8}$vcs_info_msg_1_`git_dirty` $vcs_info_msg_2_%f"
#}

# Displays the exec time of the last command if set threshold was exceeded
#

cmd_exec_time() {
    local stop=`date +%s`
    local start=${cmd_timestamp:-$stop}
    let local elapsed=$stop-$start
    if [ $elapsed -gt 3 ]; then
        local elapsed_format=""
        if (($elapsed/3600 != 0)); then
            elapsed_format=$(($elapsed/3600))"h"
        fi
        if (($elapsed%3600/60 != 0)); then
            elapsed_format=$elapsed_format$(($elapsed%3600/60))"m"
        fi
        if (($elapsed%60 != 0)); then
            elapsed_format=$elapsed_format$(($elapsed%60))"s"
        fi
        #echo "羽${elapsed_format}"
        echo "  ${icon_hourglass}${elapsed_format}"
    fi
}

# Get the initial timestamp for cmd_exec_time
#
preexec() {
    cmd_timestamp=`date +%s`
    terminal_title_status "$1"
}

precmd() {
    terminal_title_status
}

# Set the title to <emoji><project>, only under /data/Projects or ${HOME}/Projects
# (project is the directory right after it). $1: start -> ⏳, done_ok -> ✅, done_nok -> ❌, else no emoji
#
terminal_title_print() {
    local root emoji
    case ${PWD} in
        /data/Projects/*) root=/data/Projects ;;
        "${HOME}"/Projects/*) root=${HOME}/Projects ;;
        *) return ;;
    esac
    case $1 in
        start)    emoji=⏳ ;;
        done_ok)  emoji=✅ ;;
        done_nok) emoji=❌ ;;
        *)        emoji= ;;
    esac
    print -n -- "\e]2;${emoji}${${PWD#${root}/}%%/*}\a"
}

# Called from both hooks, set ZSH_THEME_AUTO_TITLE=no to disable
#
terminal_title_status() {
    local exit_code=$? # exit status of the previous command, read before anything resets it
    [ "${ZSH_THEME_AUTO_TITLE}" = no ] && return
    if [ -n "$1" ]; then
        # preexec: $1 is the command line. ${PWD} is still the old one (a cd has not
        # happened yet), so only mark tracked commands and leave the title alone otherwise.
        case $1 in
            *sleep*|*make*|*bld_ipq*) tab_title_active=1; terminal_title_print start ;;
        esac
    else
        # precmd: the command is done and ${PWD} is up to date; precmd has no command
        # line, so tab_title_active (set by preexec) tells if it was a tracked one.
        if [ -n "${tab_title_active}" ] && [ "${exit_code}" -eq 0 ]; then
            terminal_title_print done_ok
        elif [ -n "${tab_title_active}" ]; then
            terminal_title_print done_nok
        else
            terminal_title_print
        fi
        tab_title_active=
    fi
}

#from ~/.zsh/oh-my-zsh/themes/bureau.zsh-theme
#ZSH_THEME_GIT_PROMPT_PREFIX="[%{$fg_bold[green]%}±%{$reset_color%}%{$fg_bold[white]%}"
#ZSH_THEME_GIT_PROMPT_SUFFIX="%{$reset_color%}]"
#ZSH_THEME_GIT_PROMPT_CLEAN="%{$fg_bold[green]%}✓%{$reset_color%}"
#ZSH_THEME_GIT_PROMPT_AHEAD="%{$fg[cyan]%}▴%{$reset_color%}"
#ZSH_THEME_GIT_PROMPT_BEHIND="%{$fg[magenta]%}▾%{$reset_color%}"
#ZSH_THEME_GIT_PROMPT_STAGED="%{$fg_bold[green]%}●%{$reset_color%}"
#ZSH_THEME_GIT_PROMPT_UNSTAGED="%{$fg_bold[yellow]%}●%{$reset_color%}"
#ZSH_THEME_GIT_PROMPT_UNTRACKED="%{$fg_bold[red]%}●%{$reset_color%}"
#

#  ●                      
# if [ "$(echo $SSH_CLIENT | awk '{print $1}')" = "10.11.55.99" ] || [ "${HOST}" = "zhangcl-neon" ]; then
if true; then
    #local DIRTY_STRING=""
    ZSH_THEME_GIT_PROMPT_PREFIX="( "
    ZSH_THEME_GIT_PROMPT_SUFFIX=")"
    ZSH_THEME_GIT_PROMPT_CLEAN=""
    # ZSH_THEME_GIT_PROMPT_AHEAD="%{$FG[039]%}🔝%{$reset_color%}"
    # ZSH_THEME_GIT_PROMPT_BEHIND="%{$FG[165]%}🔙%{$reset_color%}"
    # ZSH_THEME_GIT_PROMPT_AHEAD="⏫"
    # ZSH_THEME_GIT_PROMPT_BEHIND="⏬"
    # ZSH_THEME_GIT_PROMPT_AHEAD="🔺"
    # ZSH_THEME_GIT_PROMPT_BEHIND="🔻"
    # ZSH_THEME_GIT_PROMPT_AHEAD="🔼 "
    # ZSH_THEME_GIT_PROMPT_BEHIND="🔽 "
    # ZSH_THEME_GIT_PROMPT_STAGED="%{$FG[040]%}🔨%{$reset_color%}"
    # ZSH_THEME_GIT_PROMPT_UNSTAGED_ONLY="%{$FG[226]%}🍑%{$reset_color%}"
    # ZSH_THEME_GIT_PROMPT_UNSTAGED="%{$FG[226]%}🔧%{$reset_color%}"
    # ZSH_THEME_GIT_PROMPT_UNTRACKED="%{$FG[160]%}🛠️ %{$reset_color%}"
    # ZSH_THEME_GIT_PROMPT_UNMERGED="%{$FG[039]%}⛏️ %{$reset_color%}"

    ZSH_THEME_GIT_PROMPT_AHEAD="%{$FG[039]%}📤%{$reset_color%}"
    ZSH_THEME_GIT_PROMPT_BEHIND="%{$FG[165]%}📥%{$reset_color%}"

    ZSH_THEME_GIT_PROMPT_STAGED="%{$FG[040]%}✅%{$reset_color%}"
    ZSH_THEME_GIT_PROMPT_UNSTAGED_ONLY="%{$FG[226]%}📝%{$reset_color%}"
    ZSH_THEME_GIT_PROMPT_UNSTAGED="%{$FG[226]%}🔧%{$reset_color%}"
    ZSH_THEME_GIT_PROMPT_UNTRACKED="%{$FG[160]%}🆕%{$reset_color%}"
    ZSH_THEME_GIT_PROMPT_UNMERGED="%{$FG[039]%}❌%{$reset_color%}"

    icon_hourglass="⏳%{$reset_color%}"
    icon_prompts_ko="⛔%{$reset_color%}"
    icon_date="📆 %{$reset_color%}"
    icon_ip="%{$FG[039]%}🌐 %{$reset_color%}"
else
    local DIRTY_STRING=""
    ZSH_THEME_GIT_PROMPT_PREFIX="( "
    ZSH_THEME_GIT_PROMPT_SUFFIX=")"
    ZSH_THEME_GIT_PROMPT_CLEAN=""
    ZSH_THEME_GIT_PROMPT_AHEAD="%{$FG[039]%}%{$reset_color%}"
    ZSH_THEME_GIT_PROMPT_BEHIND="%{$FG[165]%}%{$reset_color%}"
    ZSH_THEME_GIT_PROMPT_STAGED="%{$FG[040]%}${DIRTY_STRING}%{$reset_color%}"
    ZSH_THEME_GIT_PROMPT_UNSTAGED_ONLY="%{$FG[226]%}⚡%{$reset_color%}"
    ZSH_THEME_GIT_PROMPT_UNSTAGED="%{$FG[226]%}${DIRTY_STRING}%{$reset_color%}"
    ZSH_THEME_GIT_PROMPT_UNTRACKED="%{$FG[160]%}${DIRTY_STRING}%{$reset_color%}"
    ZSH_THEME_GIT_PROMPT_UNMERGED="%{$FG[039]%}${DIRTY_STRING}%{$reset_color%}"

    icon_hourglass="⏳"
    icon_prompts_ko="⚠️ "
    icon_date=""
    icon_ip=""
fi

local FLAGS='--ignore-submodules=dirty'

bureau_git_branch () {
  ref=$(git symbolic-ref HEAD 2> /dev/null) || \
  ref=$(git rev-parse --short HEAD 2> /dev/null) || return
  echo "${ref#refs/heads/}"
}

bureau_git_status() {
  git_status=""

  # Single git status call (with branch header) covers both file and
  # ahead/behind/diverged checks; avoids a second full repo scan.
  git_index=$(git status ${FLAGS} --porcelain -b 2> /dev/null)

  # check status of files (skip the leading "## ..." branch header line)
  local file_lines="${git_index#*$'\n'}"
  if [ -n "$file_lines" ]; then
    if $(echo "$file_lines" | grep -q '^[AMRD]. '); then
      git_status="${git_status}$ZSH_THEME_GIT_PROMPT_STAGED"
    fi
    if $(echo "$file_lines" | grep -q '^.[MTD] '); then
      git_status="${git_status}$ZSH_THEME_GIT_PROMPT_UNSTAGED"
    fi
    if $(echo "$file_lines" | grep -q -E '^\?\? '); then
      git_status="${git_status}$ZSH_THEME_GIT_PROMPT_UNTRACKED"
    fi
    if $(echo "$file_lines" | grep -q '^UU '); then
      git_status="${git_status}$ZSH_THEME_GIT_PROMPT_UNMERGED"
    fi
  else
    git_status="${git_status}$ZSH_THEME_GIT_PROMPT_CLEAN"
  fi

  # check status of local repository (branch header line only)
  if $(echo "$git_index" | grep -q '^## .*ahead'); then
    git_status="${git_status}$ZSH_THEME_GIT_PROMPT_AHEAD"
  fi
  if $(echo "$git_index" | grep -q '^## .*behind'); then
    git_status="${git_status}$ZSH_THEME_GIT_PROMPT_BEHIND"
  fi
  if $(echo "$git_index" | grep -q '^## .*diverged'); then
    git_status="${git_status}$ZSH_THEME_GIT_PROMPT_DIVERGED"
  fi
  if [ -f "$(git rev-parse --git-path refs/stash 2> /dev/null)" ]; then
    git_status="${git_status}$ZSH_THEME_GIT_PROMPT_STASHED"
  fi
  if [ "${git_status}" = "${ZSH_THEME_GIT_PROMPT_UNSTAGED}" ]; then
    git_status="$ZSH_THEME_GIT_PROMPT_UNSTAGED_ONLY"
  fi

  echo ${git_status}
}
if [ -z "${ZSH_THEME_GIT_PROMPT}" ]; then
    ZSH_THEME_GIT_PROMPT=yes
fi
bureau_git_prompt () {
  #local _pwd=$(command pwd)
  #if [ "${_pwd}" =~ "xxx" ]; then
  if [ "${ZSH_THEME_GIT_PROMPT}" = "no" ]; then
      #_result="( %{$FG[123]%}%{$reset_color%})"
      _result=""
  else
      local _branch=$(bureau_git_branch)
      local _status=$(bureau_git_status)
      #if has space in reture value
      #local _status="$(bureau_git_status)"
      local _result=""
      if [ -n "${_branch}" ]; then
        _result="$ZSH_THEME_GIT_PROMPT_PREFIX$_branch"
        if [ -n "${_status}" ]; then
          _result="$_result $_status"
        fi
        _result="$_result$ZSH_THEME_GIT_PROMPT_SUFFIX"
      fi
  fi
  echo $_result
}


# Output additional information about paths, repos and exec time
#
#precmd() {
    #vcs_info # Get version control info before we start outputting stuff
    #print -P "\n$(repo_information) %F{yellow}$(cmd_exec_time)%f"
#}


# if [ "$(echo $SSH_CLIENT | awk '{print $1}')" = "10.11.55.99" ] || [ "${HOST}" = "zhangcl-neon" ]; then
if true; then
    # system_icon: leading icon; username_color: 256-color code for the user name
    case "${HOST}" in
        zhangcl-neon)
            system_icon="🖥️"
            username_color="031" # blue
            ubuntu="%{$FG[081]%}U%{$FG[045]%}B%{$FG[039]%}U%{$FG[033]%}N%{$FG[027]%}T%{$FG[026]%}U" # sky cyan -> blue
            ;;
        zhangclsrv01)
            system_icon="🗄️"
            username_color="098" # purple
            ubuntu="%{$FG[207]%}U%{$FG[200]%}B%{$FG[163]%}U%{$FG[126]%}N%{$FG[089]%}T%{$FG[053]%}U" # magenta -> deep purple
            ;;
        zhangclsrv02)
            system_icon="🏭"
            username_color="208" # orange
            ubuntu="%{$FG[214]%}U%{$FG[208]%}B%{$FG[202]%}U%{$FG[166]%}N%{$FG[130]%}T%{$FG[094]%}U" # orange -> dark brown
            ;;
        zhangclsrv03)
            system_icon="🗄️"
            username_color="034" # green
            ubuntu="%{$FG[155]%}U%{$FG[154]%}B%{$FG[076]%}U%{$FG[070]%}N%{$FG[028]%}T%{$FG[022]%}U" # lime -> dark green
            ;;
        *)
            system_icon="🗄️"
            username_color="245" # gray
            ubuntu="%{$FG[242]%}U%{$FG[241]%}B%{$FG[240]%}U%{$FG[239]%}N%{$FG[238]%}T%{$FG[237]%}U" # gray
            ;;
    esac
    prompt_username="%{$FG[${username_color}]%}%n%f" #blue
else
    username_color="031"
    if [ "${HOST}" = "zhangcl-Latitude-E5440" ] || [ "${HOST}" = "ubuntuvmwarezhangcl" ]; then
        system_icon=""
    elif [ "${HOST}" = "zhangcl-OptiPlex-7010" ] || [ "${HOST}" = "zhangcl-neon" ]; then
        system_icon="ﲾ"
    else
        system_icon=""
    fi
fi
cmd_print_host() {
    echo "$system_icon"
}

#get ip
expected_networks=(enp0s31f6 ens192 eno2)
av_networks=($(ls /sys/class/net))
#echo ${expect_networks}
#echo ${av_networks}
for an_av_network in ${av_networks[*]}; do
    #echo ${an_av_network}
    for a_expected_network in ${expected_networks[*]}; do
        #echo ">${a_expected_network}"
        if [ "${an_av_network}" = "${a_expected_network}" ]; then
            #echo ">>>${a_expected_network}"
            ip=$(ifconfig ${a_expected_network} | awk '/inet / {print $2}')
            break
        fi
    done
    if [ -n "${ip}" ]; then
        break
    fi
done
#echo ${ip}

show_ip ()
{
    if [ -n "${ip}" ]; then
        echo "(${icon_ip}${ip})"
    fi
}


prompts_ok="%{$FG[242]%}>%{$FG[241]%}>%{$FG[239]%}>%{$FG[238]%}>%{$FG[237]%}>%{$FG[236]%}>%f"
prompts_ko="%{$FG[196]%}>%{$FG[202]%}>%{$FG[208]%}>%{$FG[214]%}>%{$FG[220]%}>%{$FG[226]%}>%f"

# Define prompts
#   羽  力 ﲾ    
#PROMPT=$'%{\e[38;5;172m%} %{\e[38;5;242m%}U%{\e[38;5;241m%}B%{\e[38;5;240m%}U%{\e[38;5;239m%}N%{\e[38;5;238m%}T%{\e[38;5;237m%}U %{\e[38;5;31m%}%n%{\e[0m%}@%M: %{\e[38;5;255m%}%~%{\e[0m%} $(git_prompt_info) [%{\e[38;5;248m%}%w %*%{\e[0m%}] %{\e[38;5;200m%}$(cmd_exec_time)%{\e[0m%}
#%(?.%{\e[38;5;242m%}>%{\e[38;5;241m%}>%{\e[38;5;239m%}>%{\e[38;5;238m%}>%{\e[38;5;237m%}>%{\e[38;5;236m%}>%{\e[38;5;235m%}>%{\e[0m%}.%{\e[38;5;21m%}>%{\e[38;5;20m%}>%{\e[38;5;19m%}>%{\e[38;5;18m%}>%{\e[38;5;17m%}>%{\e[0m%}'
#fixed color
#PROMPT='%{$FG[202]%}$(cmd_print_host) %{$FG[242]%}U%{$FG[241]%}B%{$FG[240]%}U%{$FG[239]%}N%{$FG[238]%}T%{$FG[237]%}U %{$FG[031]%}%n%f@%M: %{$FG[255]%}%~%f $(git_prompt_info) [%{$FG[248]%}%w %*%f] %{$FG[214]%}   $(cmd_exec_time)%f
#%(?.%{$FG[242]%}>%{$FG[241]%}>%{$FG[239]%}>%{$FG[238]%}>%{$FG[237]%}>%{$FG[236]%}>%{$FG[235]%}>%f.%{$FG[196]%}>%{$FG[202]%}>%{$FG[208]%}>%{$FG[214]%}>%{$FG[220]%}>%{$FG[226]%}>%f'
#for all color schemes
#PROMPT='%{$FG[${username_color}]%}$(cmd_print_host) %{$FG[242]%}U%{$FG[241]%}B%{$FG[240]%}U%{$FG[239]%}N%{$FG[238]%}T%{$FG[237]%}U %{$FG[031]%}%n%f@%M: %B%~%b $(bureau_git_prompt) [%{$FG[248]%}%w %*%f] %{$FG[214]%}   $(cmd_exec_time)%f
#%(?.%{$FG[242]%}>%{$FG[241]%}>%{$FG[239]%}>%{$FG[238]%}>%{$FG[237]%}>%{$FG[236]%}>%f.%{$FG[196]%}>%{$FG[202]%}>%{$FG[208]%}>%{$FG[214]%}>%{$FG[220]%}>%{$FG[226]%}>%f)'
#PROMPT='%{$FG[${username_color}]%}$(cmd_print_host) %{$FG[242]%}U%{$FG[241]%}B%{$FG[240]%}U%{$FG[239]%}N%{$FG[238]%}T%{$FG[237]%}U %{$FG[${username_color}]%}%n%f@%M$(show_ip): %B%~%b $(bureau_git_prompt) [${icon_date}%{$FG[248]%}%w %*%f]%(?.. %{$FG[196]%}${icon_prompts_ko}%f)%{$FG[214]%}$(cmd_exec_time)%f
#%(?.${prompts_ok}.${prompts_ko})'
#PROMPT='%{$FG[202]%}$(cmd_print_host) %{$FG[242]%}U%{$FG[241]%}B%{$FG[240]%}U%{$FG[239]%}N%{$FG[238]%}T%{$FG[237]%}U %{$FG[031]%}%n%f@%M: %{$FG[255]%}%~%f $(git_prompt_info) [%{$FG[248]%}%w %*%f] %{$FG[214]%}   $(cmd_exec_time)%f
#%(?.%{$FG[242]%}>%{$FG[241]%}>%{$FG[239]%}>%{$FG[238]%}>%{$FG[237]%}>%{$FG[236]%}>%{$FG[235]%}>%f.%{$FG[196]%}>%{$FG[197]%}>%{$FG[198]%}>%{$FG[199]%}>%{$FG[200]%}>%{$FG[201]%}>%f'
#PROMPT='%{$FG[202]%}$(cmd_print_host) %{$FG[242]%}U%{$FG[241]%}B%{$FG[240]%}U%{$FG[239]%}N%{$FG[238]%}T%{$FG[237]%}U %{$FG[031]%}%n%f@%M: %{$FG[255]%}%~%f $(git_prompt_info) [%{$FG[248]%}%w %*%f] %{$FG[214]%}   $(cmd_exec_time)%f
#%(?.%{$FG[242]%}>%{$FG[241]%}>%{$FG[239]%}>%{$FG[238]%}>%{$FG[237]%}>%{$FG[236]%}>%{$FG[235]%}>%f.%{$FG[196]%}%{$FG[197]%}%{$FG[198]%}%{$FG[199]%}%{$FG[200]%}%{$FG[201]%}%f'
#PROMPT='%{$FG[202]%} %{$FG[242]%}U%{$FG[241]%}B%{$FG[240]%}U%{$FG[239]%}N%{$FG[238]%}T%{$FG[237]%}U %{$FG[031]%}%n%f@%M: %{$FG[255]%}%~%f $(git_prompt_info) [%{$FG[248]%}%w %*%f] %{$FG[214]%}   $(cmd_exec_time)%f
#%(?.%{$FG[242]%}>%{$FG[241]%}>%{$FG[239]%}>%{$FG[238]%}>%{$FG[237]%}>%{$FG[236]%}>%{$FG[235]%}>%f.%{$FG[196]%}>%{$FG[197]%}>%{$FG[198]%}>%{$FG[199]%}>%{$FG[200]%}>%{$FG[201]%}>%f'
#PROMPT="%(?.%F{magenta}.%F{red})❯%f " # Display a red prompt char on failure
#RPROMPT="%F{8}${SSH_TTY:+%n@%m}%f"    # Display username if connected via SSH
#
# now
PROMPT='${system_icon} '                           # system icon
PROMPT+='${ubuntu} '                               # ubuntu icon
PROMPT+='${prompt_username}'                       # username
PROMPT+='@%M'                                      # @host
PROMPT+='$(show_ip): '                             # ip
PROMPT+='%B%~%b '                                  # current dir (bold)
PROMPT+='$(bureau_git_prompt) '                    # git info
PROMPT+='[${icon_date}%{$FG[248]%}%w %*%f]'        # [date icon, weekday day, time]
PROMPT+='%(?.. %{$FG[196]%}${icon_prompts_ko}%f)'  # failure icon, only if last cmd failed
PROMPT+='%{$FG[214]%}$(cmd_exec_time)%f'           # command execution time
PROMPT+=$'\n'                                      # line break
PROMPT+='%(?.${prompts_ok}.${prompts_ko})'         # prompt char: ok / ko

# ------------------------------------------------------------------------------
#
# List of vcs_info format strings:
#
# %b => current branch
# %a => current action (rebase/merge)
# %s => current version control system
# %r => name of the root directory of the repository
# %S => current path relative to the repository root directory
# %m => in case of Git, show information about stashes
# %u => show unstaged changes in the repository
# %c => show staged changes in the repository
#
# List of prompt format strings:
#
# prompt:
# %F => color dict
# %f => reset color
# %~ => current path
# %* => time
# %n => username
# %m => shortname host
# %(?..) => prompt conditional - %(condition.true.false)
#
#  %B - %b bold start to end
#  %U - %u underline start to end
#  $fg_bold[color]
#
# ------------------------------------------------------------------------------
