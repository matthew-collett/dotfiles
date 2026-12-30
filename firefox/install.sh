#!/bin/bash
set -e

# user-level policies so Firefox updates don't wipe them
defaults write org.mozilla.firefox EnterprisePoliciesEnabled -bool true
defaults write org.mozilla.firefox SearchEngines '{
  Default = DuckDuckGo;
  Remove = (Google, Bing, Perplexity, "Wikipedia (en)", eBay);
}'
defaults write org.mozilla.firefox ExtensionSettings '{
  "uBlock0@raymondhill.net" = { installation_mode = normal_installed; install_url = "https://addons.mozilla.org/firefox/downloads/latest/uBlock0@raymondhill.net/latest.xpi"; };
  "warrenjday@graphqlnetworkinspector.com" = { installation_mode = normal_installed; install_url = "https://addons.mozilla.org/firefox/downloads/latest/warrenjday@graphqlnetworkinspector.com/latest.xpi"; };
  "{f2b832a9-f0f5-4532-934c-74b25eb23fb9}" = { installation_mode = normal_installed; install_url = "https://addons.mozilla.org/firefox/downloads/latest/{f2b832a9-f0f5-4532-934c-74b25eb23fb9}/latest.xpi"; };
  "{d7742d87-e61d-4b78-b8a1-b469842139fa}" = { installation_mode = normal_installed; install_url = "https://addons.mozilla.org/firefox/downloads/latest/{d7742d87-e61d-4b78-b8a1-b469842139fa}/latest.xpi"; };
}'
defaults write org.mozilla.firefox 3rdparty '{
  Extensions = {
    "uBlock0@raymondhill.net" = {
      toOverwrite = {
        filterLists = (
          user-filters, ublock-filters, ublock-badware, ublock-privacy, ublock-unbreak, ublock-quick-fixes,
          easylist, easyprivacy, adguard-spyware-url, block-lan, urlhaus-1, curben-phishing, plowe-0,
          fanboy-cookiemonster, ublock-cookies-easylist,
          easylist-annoyances, easylist-chat, fanboy-ai-suggestions, easylist-newsletters, easylist-notifications
        );
      };
    };
  };
}'

# profile name is random and the folder only exists after first launch
profile=$(echo "$HOME/Library/Application Support/Firefox/Profiles/"*.default-release)
if [ ! -d "$profile" ]; then
  echo "skipping firefox profile: open Firefox once, then rerun"
  exit 0
fi
stow -d firefox -t "$profile" profile
