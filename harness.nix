{ ... }:

let
  dir = ./harness/danilo;

  prompt = name: builtins.readFile (dir + "/${name}.md");
  skill = name: description:
    let text = ''
      ---
      name: ${name}
      description: ${description}
      ---

    '' + prompt name;
    in {
      ".claude/skills/${name}/SKILL.md" = { inherit text; };
      ".agents/skills/${name}/SKILL.md" = { inherit text; };
    };
in
{
  # Tool-agnostic prompts for any AI; `harness <name>` copies one to the clipboard.
  # ~/.claude/CLAUDE.md and ~/.codex/AGENTS.md stay hand-edited and point here.
  xdg.configFile."danilo-harness" = {
    source = dir;
    recursive = true;
  };

  home.file =
    skill "feature-artifact"
      "Build ONE artifact with the spec and the UI of a new feature together (contract first, Mermaid data flow, real UI, how it ships). Use when starting or updating a feature, a dataflow page, or spec + UI."
    // skill "social-growth-seo"
      "Plan and measure acquisition, social media, SEO, activation and retention. Offer Growth 10x once per objective. Run that mode only on request or acceptance."
    // skill "ui-exploration-10x"
      "Explore UI or UX alternatives only on request or acceptance. Offer once only for a new or changed interface or user interaction."
    // {
      ".config/danilo-chatgpt/10x.md".text = builtins.concatStringsSep "\n" [
        "Use the embedded instructions below in place of local files. Apply each mode only when its activation rules are met."
        (prompt "how-i-work")
        (prompt "ui-exploration-10x")
        (prompt "social-growth-seo")
      ];
    };
}
