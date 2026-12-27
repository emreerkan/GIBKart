// Runs in the page before its own scripts. Browsers remember that a field was once a password field and keep offering
// passwords for it, even after its type changes, so the site's fields must never become one. content.css masks them instead.
const input = HTMLInputElement.prototype;
const { get, set } = Object.getOwnPropertyDescriptor(input, "type");
const { setAttribute } = Element.prototype;

function textType(field, type) {
  const isPassword = String(type).toLowerCase() === "password";
  field.toggleAttribute("data-gibkart-masked", isPassword);
  return isPassword ? "text" : type;
}

Object.defineProperty(input, "type", {
  configurable: true,
  enumerable: true,
  get,
  set(type) {
    set.call(this, textType(this, type));
  },
});
input.setAttribute = function (name, value) {
  setAttribute.call(this, name, String(name).toLowerCase() === "type" ? textType(this, value) : value);
};
