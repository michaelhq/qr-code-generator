// Content of the QR code: type, input fields, payload text and encoding (Nayuki QR code generator library).
// Payload formats as in the FreeCAD macro "QR-Code Generator" (V1.03).
import qrcodegen from "./vendor/qrcodegen/qrcodegen.js";

const enc = encodeURIComponent;
const digitsPlus = (s) => String(s).replace(/[^\d+]/g, "");
// Wi-Fi: \ ; , : " are escaped with a backslash
const wifiEsc = (s) => String(s).replace(/([\\;,:"])/g, "\\$1");
// vCard 3.0: escape \ , ; and line breaks in values
const vEsc = (s) => String(s).replace(/\\/g, "\\\\").replace(/([,;])/g, "\\$1").replace(/\r?\n/g, "\\n");

// Field: [key, label, kind ("text" | "area" | "select" | "check"), default, extra]
export const TYPES = {
  link: {
    label: "Link (URL)",
    fields: [["url", "URL", "text", "https://michaelhq.github.io/qr-code-generator/", { placeholder: "https://example.com" }]],
    payload: (d) => {
      const u = d.url.trim();
      if (!u || /^[a-z]+:\/*$/i.test(u)) throw new Error("Enter the URL.");
      return u;
    },
  },
  wifi: {
    label: "Wi-Fi",
    fields: [
      ["ssid", "Network name (SSID)", "text", ""],
      ["password", "Password", "text", "", { secret: true }],
      ["encryption", "Encryption", "select", "WPA", { options: [["WPA", "WPA / WPA2 / WPA3"], ["WEP", "WEP"], ["nopass", "None"]] }],
      ["hidden", "Hidden network", "check", false],
    ],
    payload: (d) => {
      if (!d.ssid) throw new Error("Enter the network name.");
      return `WIFI:T:${d.encryption};S:${wifiEsc(d.ssid)};P:${d.encryption === "nopass" ? "" : wifiEsc(d.password)};H:${d.hidden ? "true" : "false"};;`;
    },
  },
  vcard: {
    label: "Contact (vCard)",
    fields: [
      ["first", "First name", "text", ""], ["last", "Last name", "text", ""],
      ["org", "Organization", "text", ""], ["title", "Position", "text", ""],
      ["phone", "Phone", "text", ""], ["email", "E-mail", "text", ""],
      ["url", "Website", "text", ""], ["address", "Address", "text", ""],
      ["note", "Note", "text", ""],
    ],
    payload: (d) => {
      if (!d.first && !d.last && !d.org) throw new Error("Enter a name or an organization.");
      const lines = ["BEGIN:VCARD", "VERSION:3.0", `N:${vEsc(d.last)};${vEsc(d.first)};;;`, `FN:${vEsc(`${d.first} ${d.last}`.trim() || d.org)}`];
      const opt = [["ORG", d.org], ["TITLE", d.title], ["TEL", d.phone], ["EMAIL", d.email], ["URL", d.url], ["ADR", d.address && `;;${vEsc(d.address)};;;;`], ["NOTE", d.note]];
      for (const [k, v] of opt) if (v) lines.push(`${k}:${k === "ADR" ? v : vEsc(v)}`);
      lines.push("END:VCARD");
      return lines.join("\n");
    },
  },
  email: {
    label: "E-mail",
    fields: [["to", "To", "text", ""], ["subject", "Subject", "text", ""], ["body", "Text", "area", ""]],
    payload: (d) => {
      if (!d.to.trim()) throw new Error("Enter the e-mail address.");
      const q = [d.subject && `subject=${enc(d.subject)}`, d.body && `body=${enc(d.body)}`].filter(Boolean).join("&");
      return `mailto:${d.to.trim()}${q ? `?${q}` : ""}`;
    },
  },
  phone: {
    label: "Phone",
    fields: [["number", "Number", "text", "", { placeholder: "+41 61 123 45 67" }]],
    payload: (d) => { if (!digitsPlus(d.number)) throw new Error("Enter the phone number."); return `tel:${digitsPlus(d.number)}`; },
  },
  sms: {
    label: "SMS",
    fields: [["number", "Number", "text", ""], ["message", "Message", "area", ""]],
    payload: (d) => { if (!digitsPlus(d.number)) throw new Error("Enter the phone number."); return `SMSTO:${digitsPlus(d.number)}:${d.message.trim()}`; },
  },
  whatsapp: {
    label: "WhatsApp",
    fields: [["number", "Number with country code", "text", "", { placeholder: "+41 79 123 45 67" }], ["message", "Message", "area", ""]],
    payload: (d) => {
      const num = digitsPlus(d.number).replace(/\+/g, "");
      if (!num) throw new Error("Enter the phone number with country code.");
      return `https://wa.me/${num}${d.message.trim() ? `?text=${enc(d.message.trim())}` : ""}`;
    },
  },
  telegram: {
    label: "Telegram",
    fields: [["user", "Username", "text", "", { placeholder: "@name" }], ["message", "Message", "area", ""]],
    payload: (d) => {
      const user = d.user.trim().replace(/^@/, "");
      if (!user) throw new Error("Enter the Telegram username.");
      return `https://t.me/${user}${d.message.trim() ? `?text=${enc(d.message.trim())}` : ""}`;
    },
  },
  signal: {
    label: "Signal",
    fields: [
      ["mode", "Type", "select", "phone", { options: [["phone", "Phone number"], ["link", "Signal link"]] }],
      ["target", "Number with country code or link", "text", ""],
    ],
    payload: (d) => {
      if (d.mode === "phone") {
        const num = digitsPlus(d.target);
        if (!num.startsWith("+")) throw new Error("Enter the Signal phone number with country code (+...).");
        return `https://signal.me/#p/${num}`;
      }
      if (!d.target.trim()) throw new Error("Enter the Signal link.");
      return d.target.trim();
    },
  },
  threema: {
    label: "Threema",
    fields: [["id", "Threema ID", "text", ""], ["message", "Message", "area", ""]],
    payload: (d) => {
      const id = d.id.trim().toUpperCase();
      if (!id) throw new Error("Enter the Threema ID.");
      return `https://threema.id/${id}${d.message.trim() ? `?text=${enc(d.message.trim())}` : ""}`;
    },
  },
  text: {
    label: "Text",
    fields: [["text", "Text", "area", ""]],
    payload: (d) => { if (!d.text) throw new Error("Enter a text."); return d.text; },
  },
  location: {
    label: "Location",
    fields: [["lat", "Latitude", "text", "47.3769"], ["lon", "Longitude", "text", "8.5417"], ["label", "Label", "text", ""]],
    payload: (d) => {
      const lat = Number(d.lat), lon = Number(d.lon);
      if (!(Math.abs(lat) <= 90) || !(Math.abs(lon) <= 180) || d.lat.trim() === "" || d.lon.trim() === "") throw new Error("Enter latitude (−90 to 90) and longitude (−180 to 180).");
      const ll = `${d.lat.trim()},${d.lon.trim()}`;
      return d.label.trim() ? `geo:${ll}?q=${ll}(${enc(d.label.trim())})` : `geo:${ll}`;
    },
  },
};

export const ECC = [["LOW", "L – 7 %"], ["MEDIUM", "M – 15 %"], ["QUARTILE", "Q – 25 %"], ["HIGH", "H – 30 %"]];
const ECC_NAME = ["L", "M", "Q", "H"];

export const defaultState = () => ({
  type: "link", ecc: "MEDIUM",
  fields: Object.fromEntries(Object.entries(TYPES).map(([t, def]) => [t, Object.fromEntries(def.fields.map((f) => [f[0], f[3]]))])),
});

// Accept only known types, fields and value types (shared links, loaded settings)
export function cleanState(src) {
  const s = defaultState();
  if (!src || typeof src !== "object") return s;
  if (TYPES[src.type]) s.type = src.type;
  if (ECC.some(([e]) => e === src.ecc)) s.ecc = src.ecc;
  for (const [t, def] of Object.entries(TYPES)) {
    for (const [k, , kind, dflt, extra] of def.fields) {
      const v = src.fields?.[t]?.[k];
      if (kind === "check" ? typeof v === "boolean" : typeof v === "string") {
        if (kind === "select" && !extra.options.some(([o]) => o === v)) continue;
        s.fields[t][k] = v;
      }
    }
  }
  return s;
}

// State for the shared link: only the current type, without secrets (Wi-Fi password)
export function linkState(s) {
  const def = TYPES[s.type];
  const fields = {};
  for (const [k, , , dflt, extra] of def.fields) if (!extra?.secret && s.fields[s.type][k] !== dflt) fields[k] = s.fields[s.type][k];
  return { type: s.type, ecc: s.ecc, fields: { [s.type]: fields } };
}

// Payload and QR code; { ok, payload, bits, size, version, eccName } or { ok: false, error }
export function encode(s) {
  let payload;
  try { payload = TYPES[s.type].payload(s.fields[s.type]); } catch (e) { return { ok: false, error: e.message }; }
  if (!payload) return { ok: false, error: "Nothing to encode." };
  let q;
  try { q = qrcodegen.QrCode.encodeText(payload, qrcodegen.QrCode.Ecc[s.ecc]); }
  catch { return { ok: false, payload, error: `Too much data for a QR code (${new TextEncoder().encode(payload).length} bytes). Shorten the content or choose a lower error correction.` }; }
  let bits = "";
  for (let y = 0; y < q.size; y++) for (let x = 0; x < q.size; x++) bits += q.getModule(x, y) ? "1" : "0";
  return { ok: true, payload, bits, size: q.size, version: q.version, eccName: ECC_NAME[q.errorCorrectionLevel.ordinal] };
}

// Short name for file names: type and the readable part of the content (never the Wi-Fi password)
export function nameOf(s) {
  const d = s.fields[s.type];
  const key = { link: d.url?.replace(/^[a-z]+:\/\/(www\.)?/i, ""), wifi: d.ssid, vcard: `${d.first} ${d.last}`.trim() || d.org,
    email: d.to, phone: d.number, sms: d.number, whatsapp: d.number, telegram: d.user, signal: d.mode === "phone" ? d.target : "",
    threema: d.id, text: d.text, location: d.label || `${d.lat} ${d.lon}` }[s.type] ?? "";
  return [s.type, String(key).trim().slice(0, 40)].filter(Boolean).join(" ");
}

// Builds the content section; onChange() is called after every change
export function mount(root, state, onChange) {
  root.innerHTML = "";
  const fs = document.createElement("fieldset");
  fs.innerHTML = "<legend>Content</legend>";
  root.appendChild(fs);

  const row = (labelText, input, id) => {
    const wrap = document.createElement("div");
    wrap.className = "field";
    const head = document.createElement("div");
    head.className = "head";
    const label = document.createElement("label");
    label.textContent = labelText;
    label.htmlFor = id;
    head.appendChild(label);
    wrap.appendChild(head);
    const r = document.createElement("div");
    r.className = "row";
    input.id = id;
    r.appendChild(input);
    wrap.appendChild(r);
    return wrap;
  };
  const select = (opts, value) => {
    const el = document.createElement("select");
    for (const [v, t] of opts) { const o = document.createElement("option"); o.value = v; o.textContent = t; el.appendChild(o); }
    el.value = value;
    return el;
  };

  const typeSel = select(Object.entries(TYPES).map(([k, d]) => [k, d.label]), state.type);
  fs.appendChild(row("Type", typeSel, "c_type"));
  const fieldsBox = document.createElement("div");
  fs.appendChild(fieldsBox);
  const eccSel = select(ECC, state.ecc);
  const eccRow = row("Error correction", eccSel, "c_ecc");
  eccRow.title = "Share of the code that may be damaged or covered and still be read. Higher = more modules (smaller ones at the same size). The level is raised automatically if that does not need more modules.";
  fs.appendChild(eccRow);
  const preview = document.createElement("div");
  preview.className = "payload";
  fs.appendChild(preview);

  let timer = null;
  const changed = (live) => { clearTimeout(timer); timer = setTimeout(onChange, live ? 400 : 0); showPayload(); };

  function showPayload() {
    const r = encode(state);
    preview.innerHTML = "";
    const pre = document.createElement("pre");
    pre.textContent = r.payload ?? "";
    const info = document.createElement("p");
    info.className = r.ok ? "hint small" : "error small";
    info.textContent = r.ok ? `Version ${r.version}: ${r.size} × ${r.size} modules, error correction ${r.eccName}, ${new TextEncoder().encode(r.payload).length} bytes` : r.error;
    if (r.payload) preview.appendChild(pre);
    preview.appendChild(info);
  }

  function buildFields() {
    fieldsBox.innerHTML = "";
    const d = state.fields[state.type];
    for (const [k, label, kind, , extra = {}] of TYPES[state.type].fields) {
      let el;
      const id = `c_${state.type}_${k}`;
      if (kind === "select") {
        el = select(extra.options, d[k]);
        el.addEventListener("change", () => { d[k] = el.value; changed(false); });
      } else if (kind === "check") {
        el = document.createElement("input");
        el.type = "checkbox";
        el.checked = d[k];
        el.addEventListener("change", () => { d[k] = el.checked; changed(false); });
      } else {
        el = document.createElement(kind === "area" ? "textarea" : "input");
        if (kind === "area") el.rows = 3; else el.type = "text";
        el.value = d[k];
        if (extra.placeholder) el.placeholder = extra.placeholder;
        el.spellcheck = false;
        el.addEventListener("input", () => { d[k] = el.value; changed(true); });
      }
      const r = row(label, el, id);
      if (extra.secret) r.title = "Not stored in the shared link (address bar). Saved settings (JSON) contain it.";
      fieldsBox.appendChild(r);
    }
  }

  typeSel.addEventListener("change", () => { state.type = typeSel.value; buildFields(); changed(false); });
  eccSel.addEventListener("change", () => { state.ecc = eccSel.value; changed(false); });
  buildFields();
  showPayload();
}
