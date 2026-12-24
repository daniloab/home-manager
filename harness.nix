{ ... }:

{
  # Tool-agnostic prompts for any AI; `harness <name>` copies one to the clipboard.
  xdg.configFile."danilo-harness" = {
    source = ./harness/danilo;
    recursive = true;
  };
}
