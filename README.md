# GİB Kart Doldurma

Browser extension (Chrome + Safari, one MV3 codebase) that makes the browser's own card autofill work in the payment step of dijital.gib.gov.tr. It never stores or sends card data and only runs on `spos.gib.gov.tr`.

The card form is a GWT app in a cross-origin iframe (`https://spos.gib.gov.tr/Spos/OdemeSunucusu`). Autofill fails there because:

- the CVV is created as `type="password"` and the card number (`autocomplete="off"`) becomes one on every blur. Browsers remember that a field was ever a password field, so changing the type afterwards is not enough: both then offer passwords
- the other fields have no `autocomplete` label
- the site formats the number and looks up the card only on `keyup`, comparing with the value it saw on `keydown`

`extension/password.js` runs in the page (`world: MAIN`, before the site's scripts) and turns every attempt to set `type="password"` into a masked text field (`content.css`). `content.js` adds the labels and the missing `keyup`. Only the "Yurtiçi Kartlar" tab is covered; the foreign card tab uses `tdvdforeignkart*` ids.

## Which cards are offered

The browser fills its own saved cards. Safari offers the ones in iCloud; Chrome only those saved in Chrome or the Google account, because the iCloud Passwords extension doesn't bring cards to Chrome (tried 2026-12-27; filling works in both browsers).

## Use

- Chrome: `chrome://extensions` → Developer mode → Load unpacked → `extension/`
- Safari: run `xcodegen`, build and run the GIBKart scheme once in Xcode, then turn the extension on in Safari's settings
- Test: open `test/form.html`; it mimics the site's handlers and lists PASS/FAIL. Real autofill has to be tried on the site
