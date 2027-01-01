{
  config,
  lib,
  i-have-adhd,
  humanizer,
  ponytail,
  wshobson-agents,
  ...
}:
let
  # Skills kept in this repository (agents/skills/<name>) are linked
  # out-of-store, like the rules, so an edit reaches the next agent session
  # without a switch; adding or removing one still needs a switch.
  local = ../../../../agents/skills;
  checkout = "${config.home.homeDirectory}/nix-config/agents/skills";
  localNames = lib.attrNames (
    lib.filterAttrs (name: type: type == "directory") (builtins.readDir local)
  );

  upstream = {
    i-have-adhd = "${i-have-adhd}/skills/i-have-adhd";
    ponytail-review = "${ponytail}/skills/ponytail-review";
    postmortem-writing = "${wshobson-agents}/plugins/incident-response/skills/postmortem-writing";
  };

  # Keep parallel investigations opt-in across agents, including Codex.
  parallel = "${wshobson-agents}/plugins/agent-teams/skills/parallel-debugging";
  parallelFiles = {
    ".agents/skills/parallel-debugging/SKILL.md".text =
      let
        skill = builtins.readFile "${parallel}/SKILL.md";
      in
      assert lib.hasPrefix "---\n" skill;
      "---\ndisable-model-invocation: true\n" + lib.removePrefix "---\n" skill;
    ".agents/skills/parallel-debugging/references".source = "${parallel}/references";
    ".agents/skills/parallel-debugging/agents/openai.yaml".text = ''
      policy:
        allow_implicit_invocation: false
    '';
  };

  # humanizer's skill is its repository root, which also carries an AGENTS.md
  # meant for its own contributors; link only the files the skill uses.
  humanizerFiles = {
    ".agents/skills/humanizer/SKILL.md".source = "${humanizer}/SKILL.md";
    ".agents/skills/humanizer/agents".source = "${humanizer}/agents";
  };
in
{
  assertions = [
    {
      assertion = lib.all (
        name: !(upstream ? ${name}) && name != "humanizer" && name != "parallel-debugging"
      ) localNames;
      message = "agents/skills and the upstream skill set define the same skill name";
    }
  ];

  # ~/.agents/skills is the cross-tool Agent Skills scope.
  home.file =
    lib.listToAttrs (
      map (
        name:
        lib.nameValuePair ".agents/skills/${name}" {
          source = config.lib.file.mkOutOfStoreSymlink "${checkout}/${name}";
        }
      ) localNames
    )
    // lib.mapAttrs' (
      name: path: lib.nameValuePair ".agents/skills/${name}" { source = path; }
    ) upstream
    // parallelFiles
    // humanizerFiles;
}
