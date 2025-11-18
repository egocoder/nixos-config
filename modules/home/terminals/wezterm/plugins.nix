{ pkgs, lib, ... }:

let
  fetchWeztermPlugin = { owner, repo, rev, hash }:
    pkgs.fetchFromGitHub {
      inherit owner repo rev hash;
    };
in
{
  config.weztermPlugins = {};
}
