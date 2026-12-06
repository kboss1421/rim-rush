# Turning on real-money stat point packs

The store is built into the game: stat points in Upgrades (10 points for $0.99, 60 for $4.99, 130 for $9.99)
and team mascots in the Shop ($0.99 each, one for each of the 8 career teams). Prices are in USD before tax:
Stripe adds no tax unless you turn on Stripe Tax.
The server code is already deployed to Supabase. It only needs two keys from Stripe. Until you add them,
tapping a pack says "The store isn't switched on yet."

Stripe requires the account owner to be 18 or older, so a parent or guardian may need to own the account.

## 1. Make a Stripe account
1. Go to https://dashboard.stripe.com/register and sign up.
2. Leave it in **Test mode** for now (toggle at the top right). Test mode uses fake cards, so you can try it for free.

## 2. Add the secret key to Supabase
1. In Stripe: **Developers > API keys**. Copy the **Secret key** (it starts with `sk_test_`).
2. In Supabase: open the **rim-rush** project > **Edge Functions** > **Secrets** (also under Project Settings > Edge Functions).
3. Add a secret named `STRIPE_SECRET_KEY` and paste the key as the value. Save.

Never put this key in the game files or send it in chat. It only goes in Supabase.

## 3. Tell Stripe where to send payments
1. In Stripe: **Developers > Webhooks > Add endpoint** (or "Add destination").
2. Endpoint URL: `https://oveofzzjtlaruauzvupv.supabase.co/functions/v1/stripe-webhook`
3. Events: `checkout.session.completed` and `checkout.session.async_payment_succeeded`.
4. After saving, open the endpoint and reveal the **Signing secret** (starts with `whsec_`).
5. In Supabase secrets, add `STRIPE_WEBHOOK_SECRET` with that value.

## 4. Try it
1. Open https://kboss1421.github.io/rim-rush/, sign in, go to **Upgrades**, tap a pack.
2. Pay with the test card `4242 4242 4242 4242`, any future date, any CVC, any ZIP.
3. You come back to the game and see "+10 STAT POINTS!" (it can take a few seconds).

## 5. Go live (real money)
1. In Stripe, finish **Activate payments** (business details and the bank account that gets paid).
2. Switch off Test mode and repeat steps 2 and 3 with the **live** keys (`sk_live_...` and the live webhook's `whsec_...`),
   replacing the test values in Supabase.

## Good to know
- Stripe keeps about 2.9% + 30 cents of each payment, so a $0.99 pack pays out about $0.66.
- Points are added on the server after Stripe confirms the payment, so a player can't fake a purchase,
  and a phone's old save can't wipe them.
- Players must be signed in to buy, so the points go to their account.
- The claude.ai artifact copy has no accounts, so its store only points players to the website/app.
- If the game is ever put in the Google Play Store or Apple App Store, those stores require their own
  in-app billing instead of Stripe for digital items.
