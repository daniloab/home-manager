{
  # Python
  pip = "pip3";
  python = "python3";

  # JS
  iarn = "yarn";
  tsxw = "tsx watch";

  # Terminal
  ghostty = "open -a Ghostty --args --working-directory=$(pwd)";
  term = "open -a Terminal $(pwd)";

  # Git
  gc = "git clone";
  gcim = "git commit -m";
  gcoma = "git checkout main";
  gcoprod = "git co prod";
  gcos = "git checkout staging";
  gpcf = "gh pr create --fill";
  ghpm = "gh pr merge";
  gpoma = "git pull origin main";
  gpos = "git pull origin staging";
  gpprod = "git pull origin prod";
  gpsprod = "git push origin";

  # Node/Test
  npr = "npm run test";
  npru = "npm run test:u";

  # Claude
  ca = "claude --agentic";
  cstd = "claude --dangerously-skip-permissions";

  # Make shortcuts
  mkdl = "make dev ENV=local";
  mkd = "make dev";
  mks = "make setup";

  # Umbrella
  artifact = "~/projects/umbrella-corp/umbrella-panel/bin/artifact";
  umbrella = "lsof -ti:3333 | xargs kill 2>/dev/null; python3 -m http.server 3333 --directory ~/projects/umbrella-corp/umbrella-panel &>/dev/null & sleep 0.5 && open http://localhost:3333";

  # Zsh/shell helpers
  szsh = "source ~/.zshrc";
  ezsh = "vim ~/.zshrc";
  ealias = "vim ~/home-manager/aliases.nix";

  # Git cleanup
  clean_branches = "git branch --merged | grep -v '*' | grep -v master | xargs -n 1 git branch -D";

  # Modern CLI replacements
  ls = "eza -lag";
  cat = "bat";
  lin  = "linear issue view";
  linl = "linear issue list";
  lins = "linear issue start";

  # Kubernetes
  kclusters = "kubectl config get-contexts";
  kctx = "kubectl config current-context";

  # Nix
  ns  = "sudo darwin-rebuild switch --flake ~/home-manager#Danilos-MacBook-Pro";
  nb  = "sudo darwin-rebuild build --flake ~/home-manager#Danilos-MacBook-Pro";
  nrb = "sudo darwin-rebuild rollback";
  nup = "nix flake update ~/home-manager";
}
