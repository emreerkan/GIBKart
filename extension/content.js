// Labels the card form so the browser's own autofill recognises it. Never stores or sends card data.
const FIELDS = {
  tdvdkartno: "cc-number",
  tdvdkartsahibi: "cc-name",
  tdvdkartay: "cc-exp-month",
  tdvdkartyil: "cc-exp-year",
  tdvdkartcvv: "cc-csc",
};
const prepared = new WeakSet();

const sendKey = (field, type) => field.dispatchEvent(new KeyboardEvent(type, { bubbles: true }));

function prepare(field) {
  prepared.add(field);
  if (field.tagName !== "INPUT") return;
  // The site compares the number on keyup with the one it saw on keydown, so it needs a keydown before the first fill.
  sendKey(field, "keydown");
  // The site handles values only on keyup, which autofill may not send.
  field.addEventListener("input", (event) => {
    if (/^(insertText|delete)/.test(event.inputType ?? "")) return;
    setTimeout(() => sendKey(field, "keyup"));
  });
}

function update() {
  for (const [id, token] of Object.entries(FIELDS)) {
    const field = document.getElementById(id);
    if (!field) continue;
    if (field.getAttribute("autocomplete") !== token) field.setAttribute("autocomplete", token);
    if (!prepared.has(field)) prepare(field);
  }
}

// The form is built by script after load.
new MutationObserver(update).observe(document, {
  subtree: true,
  childList: true,
  attributes: true,
  attributeFilter: ["autocomplete", "id"],
});
update();
