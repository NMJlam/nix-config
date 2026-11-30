# Aside browser: the Homebrew cask (it updates itself), set as the default browser.
{ pkgs, username, ... }:

{
  homebrew.casks = [ "aside" ];

  # defaultbrowser names apps by the last part of their bundle ID (at.studio.AsideBrowser).
  # It does nothing when Aside is already the default; otherwise macOS asks to confirm once.
  system.activationScripts.postActivation.text = ''
    launchctl asuser "$(id -u -- ${username})" sudo --user=${username} -- \
      ${pkgs.defaultbrowser}/bin/defaultbrowser asidebrowser
  '';
}
