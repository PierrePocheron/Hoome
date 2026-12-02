#!/bin/sh
# Réglages du dépôt public, à lancer une fois après sa création. Rien de secret.
set -e
R=PierrePocheron/Hoome
gh repo edit "$R" \
  --description "Hoome: a free custom new tab page and dashboard for Chrome, Firefox and Edge. Shortcuts in folders, animated backgrounds, widgets. No account, no ads." \
  --homepage "https://hoome.dev" \
  --enable-discussions --enable-issues --enable-wiki=false --enable-projects=false \
  --add-topic new-tab,new-tab-page,newtab,dashboard,start-page,homepage,browser-extension,chrome-extension,firefox-addon,edge-extension,productivity,bookmarks,speed-dial,wallpapers,animated-wallpaper,nouvel-onglet,extension-chrome
gh label create bug --repo "$R" --color d73a4a --description "Something does not work" --force
gh label create idea --repo "$R" --color a2eeef --description "Feature idea" --force
