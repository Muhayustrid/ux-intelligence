#!/bin/zsh
set -eu

source_dir="${0:A:h}/ux-intelligence"
skill_name=ux-intelligence
primary="$HOME/.agents/skills/$skill_name"
skill_links=(
  "$HOME/.zcode/skills/$skill_name"
  "$HOME/.dsh/skills/$skill_name"
  "$HOME/.gemini/config/skills/$skill_name"
  "$HOME/.claude/skills/$skill_name"
)

[[ -r "$source_dir/SKILL.md" && -d "$source_dir/references" ]] || {
  print -u2 "Keep the installer beside the complete $skill_name folder."
  exit 1
}

# Check existing destinations before changing anything.
if [[ -e "$primary" || -L "$primary" ]]; then
  if [[ ! -d "$primary" ]] || ! diff -qr "$source_dir" "$primary"; then
    print -u2 "Existing installation differs at $primary. Compare it before updating."
    exit 1
  fi
fi
for target in "${skill_links[@]}"; do
  if [[ -e "$target" || -L "$target" ]]; then
    if [[ ! -e "$primary" || ! "$target" -ef "$primary" ]]; then
      print -u2 "Existing installation at $target. Compare it before linking."
      exit 1
    fi
  fi
done

if [[ ! -d "$primary" ]]; then
  mkdir -p "${primary:h}"
  stage=$(mktemp -d "${primary:h}/.ux-install.XXXXXXXX")
  trap '/bin/rm -rf -- "$stage"' EXIT
  cp -R "$source_dir" "$stage/"
  diff -qr "$source_dir" "$stage/$skill_name"
  # macOS cp -n / mv -n can treat an existing directory as a parent.
  # Publish by renaming the staged directory directly to the final pathname.
  /usr/bin/perl -e 'rename($ARGV[0], $ARGV[1]) or die "Install failed: $!\n"' "$stage/$skill_name" "$primary"
fi

for target in "${skill_links[@]}"; do
  mkdir -p "${target:h}"
  if [[ ! -e "$target" ]]; then
    /usr/bin/perl -e 'symlink($ARGV[0], $ARGV[1]) or die "Link failed: $!\n"' "$primary" "$target"
  fi
  [[ "$target/SKILL.md" -ef "$primary/SKILL.md" ]]
done
diff -qr "$source_dir" "$primary"
print "UX Intelligence installed and verified at $primary"
printf 'Linked: %s\n' "${skill_links[@]}"
