# General
alias o="open ."
alias z="lazygit"
alias brewup="brew upgrade && brew autoremove && brew cleanup"

# Q
alias q='rlwrap -pCyan -r -s 1000000 -H "$XDG_STATE_HOME/q/history" q'

# Socket Firewall
alias pnpm="sfw pnpm"
alias npm="sfw npm"
alias uv="sfw uv"
alias cargo="sfw cargo"

# DNS
a()     { dig +short a "$1" }
cname() { curl -fsS "https://crt.name/v1/search?apex=$1" }
mx()    { dig +short mx "$1" }
txt()   { dig +short txt "$1" }
