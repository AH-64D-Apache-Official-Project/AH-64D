// The DTC, as fza_dms_fnc_dtcFromJson takes it: world metres, fixed slots, 0 for an empty one
var DTC_VERSION = 1;
var DTC_COUNTS = { lines: 15, areas: 12, pfz: 8, nfz: 8, wp: 50, cm: 49, tt: 50 };
var DTC_POINT_KINDS = ['wp', 'cm', 'tt'];
var DTC_ROUTES = 10;
var DTC_ROUTE_NAMES = ['ALPHA', 'BRAVO', 'DELTA', 'ECHO', 'HOTEL', 'INDIA', 'KILO', 'LIMA', 'MIKE', 'OSCAR'];

// A route name: up to 5 letters or numbers, else the slot's default
function dtcRouteName(name, r) {
  var n = String(name || '').toUpperCase().replace(/[^A-Z0-9]/g, '').slice(0, 5);
  return n || DTC_ROUTE_NAMES[r];
}

function dtcSlots(n) {
  var out = [];
  for (var i = 0; i < n; i++) out.push(null);
  return out;
}

function dtcEmpty() {
  return {
    name: '',
    lines: dtcSlots(DTC_COUNTS.lines),
    areas: dtcSlots(DTC_COUNTS.areas),
    pfz: dtcSlots(DTC_COUNTS.pfz),
    nfz: dtcSlots(DTC_COUNTS.nfz),
    activePf: -1,
    nfActive: [false, false, false, false, false, false, false, false],
    nfSingle: false,
    wp: dtcSlots(DTC_COUNTS.wp),
    cm: dtcSlots(DTC_COUNTS.cm),
    tt: dtcSlots(DTC_COUNTS.tt),
    routes: [[], [], [], [], [], [], [], [], [], []],
    routeNames: DTC_ROUTE_NAMES.slice(),
    comm: commEmpty()
  };
}

// The communications part, as fza_comms_fnc_dtcRead takes it. Blank, '' or null, is what the aircraft starts with: a
// call sign given in the mission, and the presets the mission's radios have. FM2 is the same as FM1 until it is set.
// The first ten presets are the COM page's, of which eight can have a net, and the rest are the preset directory: six
// pages of ten
var COMM_PRESETS = 70, COMM_PAGE = 10, COMM_NETS = 8, COMM_SLOTS = 15, COMM_MEMBERS = 100, COMM_FILL_LAST = 4, COMM_SUFFIXES = 99, COMM_SUFFIX_LENGTH = 18;
var COMM_BANDS = { vhf: [116, 151.975], uhf: [225, 399.975], fm1: [30, 87.975], fm2: [30, 87.975] };

// A preset's net: on and auto are null where the DTC says nothing, and only the first four presets have them without it.
// auto is what fills its open slots: 0 nothing, 1 everyone, 2 to 4 A to C company, by their subscriber IDs
// Members are {callSign, team, pri} by slot, and their subscriber IDs are in the member directory
function commNet() {
  return { on: null, auto: null, ack: true, retries: 2, members: dtcSlots(COMM_SLOTS) };
}

function commPreset() {
  return { unit: '', callSign: '', vhf: null, uhf: null, fm1: null, fm2: null, primary: null, net: commNet() };
}

function commEmpty() {
  var c = { callSign: '', id: '', members: [], presets: [], suffixes: [] };
  for (var i = 0; i < COMM_PRESETS; i++) c.presets.push(commPreset());
  for (var s = 0; s < COMM_SUFFIXES; s++) c.suffixes.push('');
  return c;
}

function commCanHaveNet(p) { return p < COMM_NETS || p >= COMM_PAGE; }

function commNetOn(c, p) { return commCanHaveNet(p) && (c.presets[p].net.on === null ? p < COMM_FILL_LAST : c.presets[p].net.on); }

function commNetAuto(c, p) {
  var auto = c.presets[p].net.auto;
  return auto !== null ? auto : p < COMM_FILL_LAST ? p + 1 : 0;
}

// 1 to 3, 0 for a subscriber ID outside the companies
function commCompany(id) { return /^[1-3][A-Z]$/.test(id) ? parseInt(id, 10) : 0; }

// How a battalion's aircraft are usually numbered, offered in the member directory until something else has the place
function commRoster() {
  var all = [];
  ['ALP', 'BRV', 'CHR'].forEach(function (name, company) {
    'ABCDEFGH'.split('').forEach(function (letter, i) { all.push({ callSign: name + '1' + (i + 1), id: (company + 1) + letter }); });
  });
  return all;
}

// Three to five letters and digits, '' for anything else
function commCallSign(v) {
  var name = String(v || '').toUpperCase().replace(/[^A-Z0-9]/g, '').slice(0, 5);
  return name.length >= 3 ? name : '';
}

// A datalink subscriber ID: 0-39, A-Z, 1A-3I, '' for anything else
function commId(v) {
  var id = String(v || '').toUpperCase().replace(/[^A-Z0-9]/g, '');
  return /^([0-9]|[12][0-9]|3[0-9]|[A-Z]|[12][A-Z]|3[A-I])$/.test(id) ? id : '';
}

function commText(v, length) {
  return (typeof v === 'string' ? v : '').toUpperCase().replace(/[^A-Z0-9 .\/-]/g, '').slice(0, length).trim();
}

function commUnit(v) { return commText(v, 8); }

// A member's name, in place of its pilot's, or an entry of the SUFFIX page
function commSuffix(v) { return commText(v, COMM_SUFFIX_LENGTH); }

// A frequency in its radio's range and on a 25 kHz step, null for anything else
function commFreq(v, band) {
  var text = String(v === null || v === undefined ? '' : v).trim();
  if (!/^\d+(\.\d*)?$/.test(text)) return null;
  var steps = Math.round(parseFloat(text) * 40), f = steps / 40;
  if (Math.abs(parseFloat(text) - f) > 0.0011 || f < COMM_BANDS[band][0] || f > COMM_BANDS[band][1]) return null;
  return f;
}

function commInt(v, from, to) {
  return typeof v === 'number' && v === Math.floor(v) && v >= from && v <= to ? v : null;
}

function commMemberAt(c, callSign) {
  for (var i = 0; i < c.members.length; i++) if (c.members[i].callSign === callSign) return i;
  return -1;
}

function commAddMember(c, callSign, id) {
  if (!callSign || c.members.length >= COMM_MEMBERS || commMemberAt(c, callSign) >= 0) return;
  c.members.push({ callSign: callSign, id: id, name: '' });
}

function commFromObject(o) {
  var c = commEmpty();
  if (!o || typeof o !== 'object') return c;
  c.callSign = commCallSign(o.callSign);
  (Array.isArray(o.members) ? o.members : []).forEach(function (w) {
    if (!w || typeof w !== 'object') return;
    var count = c.members.length;
    commAddMember(c, commCallSign(w.callSign), commId(w.id));
    if (c.members.length > count) c.members[count].name = commSuffix(w.name);
  });
  (Array.isArray(o.suffixes) ? o.suffixes : []).slice(0, COMM_SUFFIXES).forEach(function (v, i) { c.suffixes[i] = commSuffix(v); });
  // The aircraft's own is one of the members too
  if (c.callSign) {
    commAddMember(c, c.callSign, commId(o.id));
    var own = c.members[commMemberAt(c, c.callSign)];
    if (own && !own.id) own.id = commId(o.id);
    c.id = own ? own.id : commId(o.id);
  }
  var presets = Array.isArray(o.presets) ? o.presets : [], directory = Array.isArray(o.presetDir) ? o.presetDir : [];
  for (var i = 0; i < COMM_PRESETS; i++) {
    var p = i < COMM_PAGE ? presets[i] : directory[i - COMM_PAGE];
    if (!p || typeof p !== 'object') continue;
    c.presets[i] = {
      unit: commUnit(p.unit), callSign: commCallSign(p.callSign),
      vhf: commFreq(p.vhf, 'vhf'), uhf: commFreq(p.uhf, 'uhf'), fm1: commFreq(p.fm1, 'fm1'), fm2: commFreq(p.fm2, 'fm2'),
      primary: commInt(p.primary, 0, 3), net: commCanHaveNet(i) ? commNetFromObject(c, p.net) : commNet()
    };
  }
  return c;
}

function commNetFromObject(c, e) {
  var net = commNet();
  if (e === 0) net.on = false;
  if (!e || typeof e !== 'object' || Array.isArray(e)) return net;
  net.on = true;
  net.auto = commInt(e.auto, 0, COMM_FILL_LAST) || 0;
  net.ack = e.ack !== false;
  var retries = commInt(e.retries, 0, 2);
  if (retries !== null) net.retries = retries;
  (Array.isArray(e.members) ? e.members : []).forEach(function (w) {
    if (!w || typeof w !== 'object') return;
    var slot = commInt(w.slot, 0, COMM_SLOTS - 1), name = commCallSign(w.callSign);
    if (slot === null || !name || net.members[slot] || commSlotOf(net, name) >= 0) return;
    commAddMember(c, name, '');
    net.members[slot] = { callSign: name };
    if (w.team === false) net.members[slot].team = false;
    if (typeof w.pri === 'boolean') net.members[slot].pri = w.pri;
  });
  return net;
}

function commSlotOf(net, callSign) {
  for (var i = 0; i < COMM_SLOTS; i++) if (net.members[i] && net.members[i].callSign === callSign) return i;
  return -1;
}

// Only what is set, 0 for a preset with nothing set
function commToObject(c) {
  var presets = c.presets.map(function (p, i) {
    var o = {}, net = commNetToObject(c, i);
    ['unit', 'callSign', 'vhf', 'uhf', 'fm1', 'fm2', 'primary'].forEach(function (k) { if (p[k] !== null && p[k] !== '') o[k] = p[k]; });
    if (net !== null) o.net = net;
    return Object.keys(o).length ? o : 0;
  });
  return {
    callSign: c.callSign,
    id: c.id,
    members: c.members.map(function (w) {
      var o = { callSign: w.callSign, id: w.id };
      if (w.name) o.name = w.name;
      return o;
    }),
    suffixes: c.suffixes.slice(0, c.suffixes.reduce(function (last, v, i) { return v ? i + 1 : last; }, 0)),
    presets: presets.slice(0, COMM_PAGE),
    presetDir: presets.slice(COMM_PAGE)
  };
}

// null where it is as the aircraft starts with, 0 for none
function commNetToObject(c, p) {
  var net = c.presets[p].net, auto = commNetAuto(c, p), members = [];
  if (!commNetOn(c, p)) return p < COMM_FILL_LAST ? 0 : null;
  net.members.forEach(function (w, slot) {
    if (!w) return;
    var o = { slot: slot, callSign: w.callSign };
    if (w.team === false) o.team = false;
    if (typeof w.pri === 'boolean') o.pri = w.pri;
    members.push(o);
  });
  if (p < COMM_FILL_LAST && !members.length && auto === p + 1 && net.ack && net.retries === 2) return null;
  return { auto: auto, ack: net.ack, retries: net.retries, members: members };
}

function commIsEmpty(c) {
  return JSON.stringify(commToObject(c)) === JSON.stringify(commToObject(commEmpty()));
}

// A point's ID by its file and slot: W01-W50, C51-C99, T01-T50
function dtcPointId(kind, slot) {
  if (kind === 'cm') return 'C' + (slot + 51);
  return (kind === 'tt' ? 'T' : 'W') + dtcPad2(slot + 1);
}

function dtcPointSlot(id) {
  var m = /^([WCT])(\d{2})$/.exec(String(id || ''));
  if (!m) return null;
  var n = parseInt(m[2], 10);
  if (m[1] === 'C') return { kind: 'cm', slot: n - 51 };
  return { kind: m[1] === 'T' ? 'tt' : 'wp', slot: n - 1 };
}

function dtcPointAt(d, id) {
  var at = dtcPointSlot(id);
  return at && d[at.kind] ? d[at.kind][at.slot] || null : null;
}

function dtcIdent(value, fallback) {
  var id = String(value || '').toUpperCase().replace(/[^A-Z0-9]/g, '').slice(0, 5);
  return id || fallback;
}

function dtcPad2(n) {
  return (n < 10 ? '0' : '') + n;
}

function dtcDefaultIdent(kind, slot) {
  return kind === 'areas' ? 'EA' + dtcPad2(slot + 1) : 'PL' + (slot < 9 ? '00' : '0') + (slot + 1);
}

// A line's kind by its ident: phase line PL..., boundary BL..., FLOT, FLET, FSCL; its ident's own characters follow
var DTC_LINE_KINDS = ['PL', 'BL', 'FLOT', 'FLET', 'FSCL'];
function dtcLineKind(id) {
  id = String(id || '');
  if (id.indexOf('FLOT') === 0) return 'FLOT';
  if (id.indexOf('FLET') === 0) return 'FLET';
  if (id.indexOf('FSCL') === 0) return 'FSCL';
  if (id.indexOf('BL') === 0) return 'BL';
  return 'PL';
}
function dtcLineSuffix(id) {
  id = String(id || '');
  var kind = dtcLineKind(id);
  return id.indexOf(kind) === 0 ? id.slice(kind.length) : id.slice(0, 5 - kind.length);
}

function dtcPoints(raw, min, max) {
  if (!Array.isArray(raw) || raw.length < min || raw.length > max) return null;
  var pts = [];
  for (var i = 0; i < raw.length; i++) {
    var p = raw[i];
    if (!Array.isArray(p) || !isFinite(p[0]) || !isFinite(p[1]) || typeof p[0] !== 'number' || typeof p[1] !== 'number') return null;
    pts.push([p[0], p[1], typeof p[2] === 'number' && isFinite(p[2]) ? p[2] : 0]);
  }
  return pts;
}

// A DTC object as the aircraft sends it, or any older or broken one, as a whole DTC
function dtcFromObject(o) {
  var d = dtcEmpty();
  if (!o || typeof o !== 'object') return d;
  d.name = String(o.name || '').toUpperCase().slice(0, 8);
  ['lines', 'areas', 'pfz', 'nfz'].forEach(function (kind) {
    var list = o[kind] || [];
    var zone = kind === 'pfz' || kind === 'nfz';
    for (var i = 0; i < DTC_COUNTS[kind]; i++) {
      var e = list[i];
      if (!e || typeof e !== 'object') continue;
      var pts = dtcPoints(e.pts, kind === 'lines' ? 2 : zone ? 3 : 4, kind === 'lines' ? 4 : zone ? 12 : 4);
      if (!pts) continue;
      d[kind][i] = zone ? { pts: pts } : { id: dtcIdent(e.id, dtcDefaultIdent(kind, i)), pts: pts };
    }
  });
  var z = o.zones || {};
  if (typeof z.activePf === 'number' && d.pfz[z.activePf]) d.activePf = z.activePf;
  for (var k = 0; k < 8; k++) d.nfActive[k] = !!(z.nfActive && z.nfActive[k] === true && d.nfz[k]);
  d.nfSingle = z.nfSingle === true;
  DTC_POINT_KINDS.forEach(function (kind) {
    var list = o[kind] || [];
    for (var i = 0; i < DTC_COUNTS[kind]; i++) {
      var e = list[i];
      if (!e || typeof e !== 'object' || !Array.isArray(e.pt) || typeof e.pt[0] !== 'number' || typeof e.pt[1] !== 'number' || !isFinite(e.pt[0]) || !isFinite(e.pt[1])) continue;
      d[kind][i] = {
        ident: String(e.ident || '').toUpperCase().slice(0, 3),
        free: String(e.free || '').toUpperCase().replace(/[^A-Z0-9 ]/g, '').slice(0, 3),
        pt: [e.pt[0], e.pt[1], typeof e.pt[2] === 'number' ? e.pt[2] : 0],
        g: String(e.g || '')
      };
    }
  });
  // A route holds waypoints, hazards and control measures, never targets or threats
  var routes = Array.isArray(o.routes) ? o.routes : [];
  for (var r = 0; r < DTC_ROUTES; r++) {
    d.routes[r] = (Array.isArray(routes[r]) ? routes[r] : []).filter(function (id) { var at = dtcPointSlot(id); return at !== null && at.kind !== 'tt'; }).slice(0, 50);
    d.routeNames[r] = dtcRouteName((Array.isArray(o.routeNames) ? o.routeNames : [])[r], r);
  }
  d.comm = commFromObject(o.comm);
  return d;
}

function dtcToJson(d, world) {
  function round(p) { return p.map(function (v) { return Math.round(v * 10) / 10; }); }
  function withId(e) { return e ? { id: e.id, pts: e.pts.map(round) } : 0; }
  function zone(e) { return e ? { pts: e.pts.map(function (p) { return round([p[0], p[1]]); }) } : 0; }
  function point(e) { return e ? { ident: e.ident, free: e.free, pt: round(e.pt), g: e.g } : 0; }
  return JSON.stringify({
    version: DTC_VERSION,
    name: d.name,
    world: world,
    lines: d.lines.map(withId),
    areas: d.areas.map(withId),
    pfz: d.pfz.map(zone),
    nfz: d.nfz.map(zone),
    zones: { activePf: d.activePf, nfActive: d.nfActive, nfSingle: d.nfSingle },
    wp: d.wp.map(point),
    cm: d.cm.map(point),
    tt: d.tt.map(point),
    routes: d.routes,
    routeNames: d.routeNames,
    comm: commToObject(d.comm)
  });
}

// A quadrilateral's corners in an order whose edges don't cross, with an area of 100 m2 or more; null if there is none
function dtcValidQuad(pts) {
  function orient(a, b, c) { return (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0]); }
  function crosses(p1, p2, p3, p4) {
    return orient(p3, p4, p1) * orient(p3, p4, p2) < 0 && orient(p1, p2, p3) * orient(p1, p2, p4) < 0;
  }
  function area(q) {
    var s = 0;
    for (var i = 0; i < 4; i++) { var n = q[(i + 1) % 4]; s += q[i][0] * n[1] - n[0] * q[i][1]; }
    return Math.abs(s) / 2;
  }
  var orders = [[0, 1, 2, 3], [0, 1, 3, 2], [0, 2, 1, 3]];
  for (var k = 0; k < orders.length; k++) {
    var q = orders[k].map(function (i) { return pts[i]; });
    if (!crosses(q[0], q[1], q[2], q[3]) && !crosses(q[1], q[2], q[3], q[0])) {
      return area(q) >= 100 ? q : null;
    }
  }
  return null;
}

// A north-up box from two opposite corners: lower left, upper left, upper right, lower right
function dtcBox(a, b) {
  var x0 = Math.min(a[0], b[0]), x1 = Math.max(a[0], b[0]);
  var y0 = Math.min(a[1], b[1]), y1 = Math.max(a[1], b[1]);
  var z = (a[2] + b[2]) / 2;
  return [[x0, y0, z], [x0, y1, z], [x1, y1, z], [x1, y0, z]];
}
