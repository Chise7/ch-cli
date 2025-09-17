if echo "$(tmux ls)" | grep -oP "(attached)"; then
    tmux display-popup -x R -y 18 -w 25% -h 25% -E "py ~/repos/ch-cli/scripts/snow.py"
    # tmux display-popup -x R -y 18 -w 25% -h 25% -E "~/repos/ch-cli/scripts/dots.sh"
    
else
    # echo "oops"
    "py ~/repos/ch-cli/scripts/snow.py"
    # "~/repos/ch-cli/scripts/dots.sh"
fi














