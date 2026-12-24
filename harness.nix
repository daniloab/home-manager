{ ... }:

let
  dir = ./harness/danilo;

  # Claude Code skill = frontmatter + the harness prompt, so the prompt keeps one source.
  skill = name: description: {
    ".claude/skills/${name}/SKILL.md".text = ''
      ---
      name: ${name}
      description: ${description}
      ---

    '' + builtins.readFile "${dir}/${name}.md";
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
    // skill "ui-exploration-10x"
      "Make 10 high-fidelity alternatives of a screen or flow (Claude Design, Mobbin as reference). Use only after the user said yes to \"Use ui exploration 10x mode?\".";
}
