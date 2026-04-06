#!/usr/bin/env bash

set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  ./create-from-template.sh <template-repo> <project-name>

Examples:
  ./create-from-template.sh https://github.com/your-org/next-template.git my-app
  ./create-from-template.sh your-org/next-template my-app

Tip (single command from GitHub):
  bash <(curl -fsSL https://raw.githubusercontent.com/josephT273/next-template/main/create-from-template.sh) josephT273/next-template my-app
EOF
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

if [[ $# -lt 2 ]]; then
  usage
  exit 1
fi

template_repo="$1"
project_name="$2"

if [[ "$template_repo" != http* && "$template_repo" != git@* && "$template_repo" == */* ]]; then
  template_repo="https://github.com/${template_repo}.git"
fi

if [[ -e "$project_name" ]]; then
  echo "Error: destination '$project_name' already exists."
  exit 1
fi

if ! command -v git >/dev/null 2>&1; then
  echo "Error: git is required."
  exit 1
fi

echo "Cloning template..."
git clone --depth 1 "$template_repo" "$project_name"

cd "$project_name"

if [[ -d .git ]]; then
  rm -rf .git
  git init >/dev/null
fi

package_name="$(printf '%s' "$project_name" | tr '[:upper:]' '[:lower:]' | tr ' ' '-' | tr -cd 'a-z0-9-')"

if [[ -f package.json ]]; then
  if command -v node >/dev/null 2>&1; then
    node -e "const fs=require('fs');const p='package.json';const j=JSON.parse(fs.readFileSync(p,'utf8'));j.name='${package_name}';fs.writeFileSync(p,JSON.stringify(j,null,2)+'\\n');"
    echo "Updated package.json name -> ${package_name}"
  else
    echo "Warning: node not found, skipped package.json name update."
  fi
fi

if [[ -f .env.example && ! -f .env ]]; then
  cp .env.example .env
  echo "Created .env from .env.example"
fi

if [[ -f pnpm-lock.yaml ]] && command -v pnpm >/dev/null 2>&1; then
  echo "Installing dependencies with pnpm..."
  pnpm install
elif [[ -f package-lock.json ]] && command -v npm >/dev/null 2>&1; then
  echo "Installing dependencies with npm..."
  npm install
elif [[ -f yarn.lock ]] && command -v yarn >/dev/null 2>&1; then
  echo "Installing dependencies with yarn..."
  yarn install
else
  echo "Skipped dependency install (no supported package manager found)."
fi

cat <<EOF

Done.
Project created at: ./$project_name

Next steps:
  cd $project_name
  git add .
  git commit -m "chore: initialize $project_name from template"
  pnpm dev
EOF
