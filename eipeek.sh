# eipeek - Ethereum Improvement Proposal utilities

# Returns the raw EIP/ERC markdown
eipraw() {
  if [[ "$1" == "-h" || "$1" == "--help" || -z "$1" ]]; then
    echo "Usage: eipraw <number>"
    echo "Print raw EIP/ERC markdown to stdout"
    echo ""
    echo "Example: eipraw 721"
    return 0
  fi

  # Try EIPs repo first
  raw=$(curl -s "https://raw.githubusercontent.com/ethereum/EIPs/refs/heads/master/EIPS/eip-$1.md")

  # If moved to ERCs or not found, fetch from ERCs repo
  if echo "$raw" | grep -qE "status: Moved|404: Not Found"; then
    raw=$(curl -s "https://raw.githubusercontent.com/ethereum/ERCs/refs/heads/master/ERCS/erc-$1.md")
  fi

  if [[ $? -eq 0 && -n "$raw" ]]; then
    echo "$raw"
  else
    sleep 1
    eipraw "$1"
  fi
}

# Open the EIP page for the given EIP
eip() {
  if [[ "$1" == "-h" || "$1" == "--help" || -z "$1" ]]; then
    echo "Usage: eip <number>"
    echo "Open EIP/ERC page in browser"
    echo ""
    echo "Example: eip 20"
    return 0
  fi
  open "https://eips.ethereum.org/EIPS/eip-$1"
}

# Shows the metadata of an EIP
eipeek() {
  if [[ "$1" == "-h" || "$1" == "--help" || -z "$1" ]]; then
    echo "Usage: eipeek <number...>"
    echo "Show title for one or more EIPs/ERCs"
    echo ""
    echo "Example: eipeek 20 721 1155"
    return 0
  fi
  for i in "$@"; do
    title=$(eipraw "$i" | head -11 | grep 'title:' | cut -c 8-)
    echo "$i: $title - https://eips.ethereum.org/EIPS/eip-$i"
  done
}

# Opens the raw EIP markdown with a pager
eipread() {
  if [[ "$1" == "-h" || "$1" == "--help" || -z "$1" ]]; then
    echo "Usage: eipread <number>"
    echo "Read EIP/ERC in vim with markdown syntax highlighting"
    echo ""
    echo "Example: eipread 4337"
    return 0
  fi
  eipraw "$1" | vim -R -c 'set syntax=markdown' -
}
