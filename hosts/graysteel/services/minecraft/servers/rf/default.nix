{ lib, pkgs, ... }:
let
  modpack = pkgs.fetchModrinthModpack {
    url = "https://asphodel.cc/resources/cf/Raspberry-Flavoured-3.3.1-Server-Pack.mrpack";
    packHash = "sha256-8Ulaw/gUrBdKwMHZS1P+Yhhl92SaAA3QnmBdDPpGNBU=";
  };
  extras = pkgs.fetchPackwizModpack {
    src = ./extras;
    packHash = "sha256-t5xI6u6cNitb6zdeptCvIzQlyyy/IZFwjpY8gosWIKE=";
  };
  modpack-with-extras = pkgs.runCommand "modpack-with-extras" { } ''
    mkdir -p $out/mods
    cp -r ${modpack}/mods/. $out/mods
    cp -r ${extras}/mods/. $out/mods
  '';
  json5 = { }: {
    type = lib.types.attrs;
    generate = name: value: pkgs.writeText name (builtins.toJSON value);
  };
in
{
  services.minecraft-servers.servers.rf = {
    enable = true;
    jvmOpts = "-Xms6860m -Xmx6860m -XX:+AlwaysPreTouch -XX:+DisableExplicitGC";
    package = pkgs.callPackage ./forge.nix { };
    serverProperties = {
      allow-flight = true;
      difficulty = 3;
      level-seed = "-83849377387518384";
      motd = "Now with Verity!";
      online-mode = false;
      simulation-distance = 5;
      spawn-protection = 0;
      view-distance = 5;
    };
    symlinks = {
      "mods" = "${modpack-with-extras}/mods";
    };
    files = {
      "config" = "${modpack}/config";
      "config/simplewhitelist/whitelist.txt".value = [
        "@whitelist@"
      ];
      "config/voicechat/voicechat-server.properties".value = {
        voice_host = "@voice_host@";
      };
      "config/worldborder.json5" = {
        format = json5 { };
        value = {
          enableCustomOverworldBorder = false;
          enableCustomNetherBorder = true;
          enableCustomEndBorder = false;
          shouldLoopToOppositeBorder = false;
          distanceTeleportedBack = 1;
          nearBorderMessage = "You're getting close to the world border!";
          hitBorderMessage = "You've hit the world border, and were teleported inside!";
          loopBorderMessage = "You've hit the world border, and have looped around the world!";
          overworldBorderPositiveX = 5000;
          overworldBorderNegativeX = -5000;
          overworldBorderPositiveZ = 5000;
          overworldBorderNegativeZ = -5000;
          netherBorderPositiveX = 1460;
          netherBorderNegativeX = -1540;
          netherBorderPositiveZ = 1510;
          netherBorderNegativeZ = -1490;
          endBorderPositiveX = 5000;
          endBorderNegativeX = -5000;
          endBorderPositiveZ = 5000;
          endBorderNegativeZ = -5000;
        };
      };
      "kubejs" = "${modpack}/kubejs";
    };
  };
}
