# Turning on ads (ad revenue)

The game is already wired for Google's ads for web games (the "Ad Placement API"):

- **Between games:** an ad can play when a player taps PLAY AGAIN, CONTINUE or Menu after a game. Never during play.
  Google limits how often these show (about once every 90 seconds at most).
- **Rewarded:** an optional "Watch an ad: +2 stat points" button in Upgrades, up to 5 times a day.
- Players who have bought anything (points or a mascot) never see the between-game ads.

Ads stay off until you add your AdSense ID. Nothing shows in the claude.ai copy of the game.

## 1. Get an AdSense account
1. Go to https://adsense.google.com and sign up. The account owner must be 18 or older, and you need an address for payment.
2. Add your site: `kboss1421.github.io`. Google checks the site before it approves it (this can take days or weeks).
   Google often turns down sites on free addresses like github.io. If that happens, buy your own domain (about $10 to $15 a year),
   point it at GitHub Pages, and add that domain instead.
3. Ads for web games may also need you to apply for **H5 Games Ads** (in AdSense, or via the form on Google's
   "Ad Placement API" page). Say Rim Rush is an HTML5 game.

## 2. Turn them on in the game
1. Find your publisher ID in AdSense (Account > Account information). It looks like `ca-pub-1234567890123456`.
2. Tell Claude the ID, or put it in `config.js` as `adClient: 'ca-pub-...'`.
3. AdSense will ask for an `ads.txt` file. Claude can add it to the kboss1421.github.io repo (it has to be at the top of the domain).
4. To try it first, set `adTest: true` to show Google's test ads, then switch it back to `false`.

## Good to know
- Ad money depends on players. A rough guide for web games is a few dollars per 1,000 ads shown, so it adds up with lots of players.
- Google pays out once you reach $100 (US) in earnings.
- In Europe and the UK, Google requires a cookie consent message. AdSense has a built-in one under Privacy & messaging.
- If many of your players are kids under 13, tell AdSense the site is child-directed. It then shows only non-personalized ads.
- Other ways to earn ad money from web games: post Rim Rush on game portals like CrazyGames or Poki. They run the ads and share the money.
