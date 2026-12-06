# Put Rim Rush on your iPhone

The game files in this folder need a free web address once. After that, your iPhone saves the game as a Home Screen app that works offline.

## 1. Host it free on GitHub Pages (one time, about 5 minutes, on your PC)

1. Sign up at github.com (free).
2. Click **+** (top right), then **New repository**. Name it `rim-rush`, leave it **Public**, and click **Create repository**.
3. On the next page, click **uploading an existing file**.
4. Drag in these 7 files from this folder. Drag the files themselves, not the folder:
   `index.html`, `sw.js`, `manifest.webmanifest`, `apple-touch-icon.png`, `icon-192.png`, `icon-512.png`, `icon-maskable-512.png`
5. Click **Commit changes**.
6. Go to **Settings**, then **Pages** (left side). Under "Branch", pick **main** and **/ (root)**, then click **Save**.
7. Wait 1 to 2 minutes and refresh that page. It shows your game's address:
   `https://YOUR-USERNAME.github.io/rim-rush/`

## 2. Install it on the iPhone

1. Open that address in **Safari**.
2. Tap the **Share** button (the square with an up arrow).
3. Scroll down and tap **Add to Home Screen**, then **Add**.
4. Open Rim Rush from the new icon once while you have internet. After that it works offline, fullscreen, like a normal app.

## Updating the game later

1. Change the files here.
2. In `sw.js`, change `rimrush-v1` to `rimrush-v2` (then v3, and so on), so phones know there's a new version.
3. Upload the changed files to the same GitHub repository, replacing the old ones.
4. Open the app on your phone while you have internet, close it, and open it again to get the update.

Note: a public repository means anyone with the address can play or view the game files. It contains nothing personal.
