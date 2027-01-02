// The Communications tab. Members are entered in the member directory on the left, which also follows the aircraft in
// the mission while the planner is open (fza_mplanner_fnc_commSeed). Each preset with a Longbow net has its own members
// from it, and both the directory and the panel on the right are for the net of the selected preset.
(function () {
  'use strict';

  var BAND_NAMES = { vhf: 'VHF', uhf: 'UHF', fm1: 'FM1', fm2: 'FM2' };
  var PRIMARY = ['VHF', 'UHF', 'FM1', 'FM2'];
  var FIELDS = ['unit', 'callSign', 'vhf', 'uhf', 'fm1', 'fm2', 'primary', 'net'];
  // The last of the tabs over the presets
  var SUFFIX_PAGE = COMM_PRESETS / COMM_PAGE;
  var ROSTER = commRoster();
  var PRI_MAX = 7;
  var CALL_SIGN_RULE = 'A call sign is 3 to 5 letters and digits.';
  var ID_RULE = 'A subscriber ID is 0 to 39, A to Z or 1A to 3I.';
  var FULL = 'The directory is full: ' + COMM_MEMBERS + ' members.';
  var VOICE_ONLY = 'Presets 9 and 10 are for voice only.';

  // Aircraft are [call sign, subscriber ID, crew names], in the order an open net takes them
  var live = { own: ['', '', 'AUTO'], aircraft: [], defaults: [], suffixes: [] };
  var selected = 0;
  var page = 0;
  var search = '';
  var addToNet = true;
  var saves = [];

  function el(id) { return document.getElementById(id); }

  function escapeHtml(s) {
    return String(s).replace(/[&<>"']/g, function (c) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
    });
  }

  function comm() { return window.fzaDtc.comm(); }

  // Under the presets, or in the member directory or the net's panel
  function note(text, where) {
    el('commNote').textContent = where ? '' : text || '';
    el('commMemberNote').textContent = where === 'members' ? text || '' : '';
    el('commNetNote').textContent = where === 'net' ? text || '' : '';
  }

  function changed() {
    window.fzaDtc.commChanged();
    render();
  }

  function startsWith(p) {
    var d = live.defaults[p];
    if (Array.isArray(d) && d.length === FIELDS.length) return d;
    return ['PRESET ' + (p + 1), 'PRE' + (p + 1), null, null, null, null, 2, p < COMM_FILL_LAST ? p + 1 : 0];
  }

  function netOn(p) { return commNetOn(comm(), p); }

  function presetName(p) { return comm().presets[p].unit || startsWith(p)[0]; }

  // Which aircraft each planned member is, by its call sign in the DTC, and the other way around: the one with its
  // subscriber ID, whatever that is called, then the one with its call sign. This aircraft is one of them
  function matches() {
    var aircraft = live.aircraft.concat(live.own[0] ? [live.own] : []), found = { aircraft: {}, member: {} };
    [function (a, w) { return w.id && a[1] === w.id; }, function (a, w) { return a[0] === w.callSign; }].forEach(function (same) {
      comm().members.forEach(function (w) {
        if (found.aircraft[w.callSign]) return;
        var a = aircraft.filter(function (x) { return !found.member[x[0]] && same(x, w); })[0];
        if (!a) return;
        found.aircraft[w.callSign] = a;
        found.member[a[0]] = w;
      });
    });
    return found;
  }

  function liveWith(at, value) { return live.aircraft.concat([live.own]).filter(function (a) { return value && a[at] === value; })[0] || null; }

  function planned(callSign) {
    var at = commMemberAt(comm(), callSign);
    return at < 0 ? null : comm().members[at];
  }

  // One of the usual call signs that isn't planned, null for anything else
  function open(callSign) {
    var r = ROSTER.filter(function (w) { return w.callSign === callSign; })[0];
    return r && !planned(callSign) ? { callSign: r.callSign, id: r.id, name: '' } : null;
  }

  // A member by its key, the call sign it has in the DTC, or would have once it is planned
  function member(key) {
    var at = planned(key) ? null : liveWith(0, key);
    return planned(key) || (at ? { callSign: at[0], id: at[1], name: '' } : open(key));
  }

  // An aircraft that isn't planned has its call sign, marked when that is another member's in the DTC
  function keyOf(a, found) { return found.member[a[0]] ? found.member[a[0]].callSign : a[0] + (planned(a[0]) ? '*' : ''); }

  // Puts one in the DTC's directory. False when it can't, with the reason on the page
  function plan(key, where) {
    if (planned(key)) return true;
    if (!member(key)) { note(key.replace('*', '') + ' is in the directory already, for another aircraft.', where); return false; }
    if (comm().members.length >= COMM_MEMBERS) { note(FULL, where); return false; }
    comm().members.push(member(key));
    return true;
  }

  // A preset's net as the aircraft will have it: for each slot {key, callSign, team, pri, own, fills}, or null. One that
  // fills an open slot by itself has fills
  function netNow(p) {
    if (!netOn(p)) return dtcSlots(COMM_SLOTS);
    var net = comm().presets[p].net, found = matches(), used = {}, room = PRI_MAX;
    var out = net.members.map(function (w) {
      if (!w) return null;
      var at = found.aircraft[w.callSign];
      if (at) used[at[0]] = true;
      return { key: w.callSign, callSign: at && !comm().callSigns ? at[0] : w.callSign, team: w.team !== false, pri: false, own: at === live.own };
    });
    var fill = commNetAuto(comm(), p);
    if (fill) {
      live.aircraft.forEach(function (a) {
        var slot = out.indexOf(null);
        if (slot < 0 || used[a[0]] || (fill !== 1 && commCompany(a[1]) !== fill - 1)) return;
        out[slot] = { key: keyOf(a, found), callSign: found.member[a[0]] && comm().callSigns ? found.member[a[0]].callSign : a[0], team: true, pri: false, own: false, fills: true };
      });
    }
    // Those set to be primary first, then the others in order while there is room
    [true, undefined].forEach(function (set) {
      out.forEach(function (m, i) {
        if (!m || (net.members[i] ? net.members[i].pri : undefined) !== set) return;
        if (m.own) { m.pri = true; return; }
        if (room < 1) return;
        m.pri = true;
        room--;
      });
    });
    return out;
  }

  // Built once, and only its values changed after that, so what is being typed is never lost
  function build() {
    var head = '<div class="comm-preset head"><span></span><span>UNIT ID</span><span>CALL SIGN</span><span>VHF</span><span>UHF</span><span>FM1</span><span>FM2</span><span>PRIMARY</span><span>L NET</span><span>MBRS</span></div>';
    var rows = '', lengths = { unit: 8, callSign: 5, vhf: 7, uhf: 7, fm1: 7, fm2: 7 };
    for (var r = 0; r < COMM_PAGE; r++) {
      rows += '<div class="comm-preset" data-comm-row="' + r + '"><span></span>';
      FIELDS.forEach(function (f) {
        var data = ' data-comm-preset="' + r + '" data-field="' + f + '"';
        if (f === 'primary') {
          rows += '<select' + data + '><option value=""></option>' + PRIMARY.map(function (name, i) { return '<option value="' + i + '">' + name + '</option>'; }).join('') + '</select>';
        } else if (f === 'net') {
          rows += '<button type="button" class="comm-box" data-comm-net="' + r + '" title="A Longbow net, for reports and targets, or voice only"></button>';
        } else {
          rows += '<input type="text" autocomplete="off" spellcheck="false" maxlength="' + lengths[f] + '"' + data + '>';
        }
      });
      rows += '<span></span></div>';
    }
    el('commPresets').innerHTML = head + rows;
    var pages = '';
    for (var g = 0; g < COMM_PRESETS / COMM_PAGE; g++) {
      pages += '<button type="button" data-comm-page="' + g + '">' + (g ? (g * COMM_PAGE + 1) + '-' + (g + 1) * COMM_PAGE : 'COM') + '</button>';
    }
    el('commPages').innerHTML = pages + '<button type="button" data-comm-page="' + SUFFIX_PAGE + '">SUFFIX</button>';
    var suffixes = '';
    for (var s = 0; s < COMM_SUFFIXES; s++) {
      suffixes += '<label><span>' + (s + 1) + '</span><input type="text" autocomplete="off" spellcheck="false" maxlength="' + COMM_SUFFIX_LENGTH + '" data-comm-suffix="' + s + '"></label>';
    }
    el('commSuffixes').innerHTML = suffixes;
  }

  function box(button, on) {
    button.classList.toggle('on', on);
    button.textContent = on ? 'X' : '';
  }

  function put(input, value, placeholder) {
    if (placeholder !== undefined && input.placeholder !== placeholder) input.placeholder = placeholder;
    if (document.activeElement !== input && input.value !== value) input.value = value;
  }

  function mhz(v) { return typeof v === 'number' ? v.toFixed(3) : ''; }

  function render() {
    if (!el('commPresets') || !el('commPresets').firstChild) return;
    var c = comm();
    var members = allMembers();
    renderPresets(c);
    renderNet(members);
    renderMembers(members);
  }

  function renderPresets(c) {
    eachNode('[data-comm-page]', function (b) {
      var g = parseInt(getData(b, 'comm-page'), 10), blank = JSON.stringify(commPreset());
      b.classList.toggle('on', g === page);
      b.classList.toggle('has', g === SUFFIX_PAGE ? c.suffixes.some(Boolean) :
        c.presets.slice(g * COMM_PAGE, (g + 1) * COMM_PAGE).some(function (p) { return JSON.stringify(p) !== blank; }));
    });
    var onSuffixes = page === SUFFIX_PAGE;
    el('commPresets').style.display = onSuffixes ? 'none' : '';
    el('commSuffixes').style.display = onSuffixes ? '' : 'none';
    el('commRule1').textContent = onSuffixes ? 'NOTE: 18 characters per suffix. The first 8 show beside the call sign.' : 'NOTE: 8 characters per unit ID.';
    el('commRule2').textContent = onSuffixes ? 'NOTE: A suffix takes the place of the pilot\'s name. Storing a blank one brings the name back.' : 'NOTE: 5 characters per call sign. This is what shows on the UFD.';
    if (onSuffixes) {
      el('commPageHint').textContent = 'The crew can give these to members on the SUFFIX page. Anything left blank is what the aircraft starts with, shown dimmed.';
      eachNode('[data-comm-suffix]', function (input) {
        var s = parseInt(getData(input, 'comm-suffix'), 10);
        put(input, c.suffixes[s], live.suffixes[s] || '');
      });
      return;
    }
    el('commPageHint').textContent = page === 0 ? 'Anything left blank is what the aircraft starts with, shown dimmed. ' + VOICE_ONLY :
      'In the preset directory. The crew can put any of these on the COM page, from its PRESET DIR page.';
    eachNode('[data-comm-row]', function (row) {
      var p = page * COMM_PAGE + parseInt(getData(row, 'comm-row'), 10), count = netNow(p).filter(Boolean).length;
      row.classList.toggle('sel', p === selected);
      row.firstChild.textContent = p + 1;
      row.lastChild.textContent = count || '';
    });
    eachNode('[data-comm-net]', function (b) {
      var p = page * COMM_PAGE + parseInt(getData(b, 'comm-net'), 10);
      b.style.visibility = commCanHaveNet(p) ? '' : 'hidden';
      box(b, netOn(p));
    });
    eachNode('[data-comm-preset]', function (input) {
      var p = page * COMM_PAGE + parseInt(getData(input, 'comm-preset'), 10), f = getData(input, 'field');
      var value = c.presets[p][f], start = startsWith(p)[FIELDS.indexOf(f)];
      if (f === 'primary') {
        input.options[0].textContent = PRIMARY[start];
        input.value = value === null ? '' : String(value);
        input.classList.toggle('unset', value === null);
      } else if (BAND_NAMES[f]) {
        put(input, mhz(value), mhz(f === 'fm2' && c.presets[p].fm1 !== null ? c.presets[p].fm1 : start));
      } else {
        put(input, value, start);
      }
    });
  }

  // The selected preset's net, with every member to assign: the net's own in its order, then the others
  function renderNet(members) {
    var net = comm().presets[selected].net, on = netOn(selected), can = commCanHaveNet(selected), now = netNow(selected);
    el('commNetTitle').textContent = (on && selected < COMM_PAGE ? 'NET ' + (selected + 1) + ' - ' : '') + presetName(selected);
    el('commNetHint').textContent = !can ? VOICE_ONLY : on ? '' : 'For voice only. With a Longbow net it can have members to send reports and targets to.';
    el('commNetOption').style.display = can ? '' : 'none';
    el('commNet').style.display = on ? '' : 'none';
    eachNode('[data-comm-option]', function (b) {
      var o = getData(b, 'comm-option');
      if (o === 'retries') b.classList.toggle('on', String(net.retries) === getData(b, 'retries'));
      else if (o === 'auto') b.classList.toggle('on', String(commNetAuto(comm(), selected)) === getData(b, 'auto'));
      else if (o !== 'clear') box(b, o === 'net' ? on : net.ack);
    });
    if (!on) return;
    el('commNetCount').textContent = now.filter(Boolean).length + ' OF ' + COMM_SLOTS;
    var first = true;
    setHtml(el('commAssign'), members.map(function (m) {
      var x = m.slot < 0 ? null : now[m.slot], cs = ' data-mbr="' + escapeHtml(m.key) + '"', line = !x && first && m !== members[0];
      if (!x) first = false;
      var tick = function (act, is, title) {
        return '<button type="button" class="comm-box' + (is ? ' on' : '') + (is && x.fills ? ' auto' : '') + '"' + cs + ' data-mbr-act="' + act + '" title="' + title + '">' + (is ? 'X' : '') + '</button>';
      };
      return '<div class="comm-assign' + (x ? '' : ' out') + (line ? ' first' : '') + '"><span class="comm-num">' + (x ? m.slot + 1 : '') + '</span>' +
        tick('pri', x && x.pri, 'Primary member: gets reports and targets. Seven at most.') +
        tick('team', x && x.team, 'Team member: gets free text and mission files') +
        '<span>' + escapeHtml(m.callSign) + '</span></div>';
    }).join(''));
  }

  // Everyone planned and everyone in the mission, this aircraft too, then the usual call signs nobody has: those in the
  // selected net in its order, then the others by call sign. An aircraft has the call sign it has in the mission, unless
  // the DTC's are to be used
  function allMembers() {
    var c = comm(), found = matches(), byKey = {}, ids = {};
    var add = function (key, w, at, isPlanned) {
      byKey[key] = {
        key: key, callSign: at && !c.callSigns ? at[0] : w.callSign, id: at ? at[1] : w.id, name: w.name, planned: isPlanned, slot: -1,
        own: at === live.own, here: !!at, who: !at ? 'Not in the mission' : at === live.own ? 'This aircraft' : at[2].join(', ')
      };
      ids[at ? at[1] : w.id] = true;
    };
    c.members.forEach(function (w) { add(w.callSign, w, found.aircraft[w.callSign], true); });
    live.aircraft.concat(live.own[0] ? [live.own] : []).forEach(function (a) { if (!found.member[a[0]]) add(keyOf(a, found), { callSign: a[0], id: a[1], name: '' }, a, false); });
    ROSTER.forEach(function (w) {
      if (!byKey[w.callSign] && !ids[w.id]) byKey[w.callSign] = { key: w.callSign, callSign: w.callSign, id: w.id, name: '', who: 'Open', open: true, slot: -1 };
    });
    netNow(selected).forEach(function (m, i) { if (m && byKey[m.key]) byKey[m.key].slot = i; });
    return Object.keys(byKey).map(function (k) { return byKey[k]; }).sort(function (a, b) {
      return a.slot >= 0 && b.slot >= 0 ? a.slot - b.slot : a.slot >= 0 ? -1 : b.slot >= 0 ? 1 :
        !a.open !== !b.open ? (a.open ? 1 : -1) : a.callSign.localeCompare(b.callSign, 'en', { numeric: true });
    });
  }

  // True when it changed
  function setHtml(list, html) {
    if (list.fzaHtml === html) return false;
    list.fzaHtml = html;
    list.innerHTML = html;
    return true;
  }

  function renderMembers(all) {
    var now = netNow(selected), name = presetName(selected);
    var found = all.filter(function (m) { return !search || (m.callSign + ' ' + m.name + ' ' + (m.here ? m.who : '')).toUpperCase().indexOf(search) >= 0; });
    el('commCount').textContent = live.aircraft.length ? live.aircraft.length + ' IN THE MISSION' : '';
    el('commDirHint').textContent = !found.length ? 'None matches.' : netOn(selected) ? 'Those in the net of ' + name + ' are first. NET puts one in it or takes it out.' :
      commCanHaveNet(selected) ? name + ' has no net. NET gives it one.' : VOICE_ONLY;
    el('btnCommAddNet').classList.toggle('on', addToNet);
    box(el('btnCommCallSigns'), comm().callSigns);
    el('commCallSignsHint').textContent = comm().callSigns ? 'Each aircraft that loads this DTC takes the call sign that its ID has here.' : 'Aircraft keep the call signs the mission gave them, and are found here by ID.';

    var html = found.map(function (m, i) {
      var x = m.slot < 0 ? null : now[m.slot], cs = ' data-mbr="' + escapeHtml(m.key) + '"', fixed = ' readonly tabindex="-1"';
      var button = function (act, text, css, title) {
        return '<button type="button" tabindex="-1"' + cs + ' data-mbr-act="' + act + '" class="' + css + '" title="' + title + '">' + text + '</button>';
      };
      return '<div class="comm-mbr' + (m.here ? ' here' : '') + (m.open ? ' open' : '') + (m.own ? ' own' : '') + (x ? ' in' : '') + '">' +
        '<span class="comm-num">' + (i + 1) + '</span>' +
        '<input type="text" maxlength="5" autocomplete="off" spellcheck="false"' + cs + ' data-mbr-field="callSign" value="' + escapeHtml(m.callSign) + '"' + (m.here && !comm().callSigns ? fixed : '') + '>' +
        '<input type="text" maxlength="2" autocomplete="off" spellcheck="false"' + cs + ' data-mbr-field="id" value="' + escapeHtml(m.id) + '"' + (m.here ? fixed : '') + '>' +
        '<input type="text" class="comm-who" maxlength="' + COMM_SUFFIX_LENGTH + '" autocomplete="off" spellcheck="false"' + cs + ' data-mbr-field="name" value="' + escapeHtml(m.name) +
        '" placeholder="' + escapeHtml(m.who) + '" title="' + (m.open ? 'Nobody has this one. NET or a change to it puts it in the DTC.' : escapeHtml(m.here ? m.who + '. ' : '') + 'A name typed here takes the place of the pilot\'s.') + '">' +
        button('net', x ? m.slot + 1 : '+', !x ? '' : x.fills ? 'auto' : 'on', !x ? 'Put it in the net' : x.fills ? 'Fills an open slot by itself. Click to keep it in that slot.' : 'In this slot of the net. Click to take it out.') +
        button('delete', 'X', m.planned ? '' : 'none', 'Delete it from the DTC') + '</div>';
    }).join('');
    // What is being typed there is kept
    var active = document.activeElement, kept = active && getData(active, 'mbr-field') ? { mbr: getData(active, 'mbr'), field: getData(active, 'mbr-field'), value: active.value, at: active.selectionStart } : null;
    if (!setHtml(el('commDirectory'), html) || !kept) return;
    eachNode('[data-mbr-field="' + kept.field + '"]', function (input) {
      if (getData(input, 'mbr') !== kept.mbr) return;
      input.focus();
      if (input.readOnly) return;
      input.value = kept.value;
      input.setSelectionRange(kept.at, kept.at);
    });
  }

  function giveNet(p) {
    if (!commCanHaveNet(p)) return false;
    if (!netOn(p)) comm().presets[p].net.on = true;
    return true;
  }

  function idHolder(id, but) {
    if (!id) return '';
    var m = comm().members.filter(function (w) { return w.id === id && w.callSign !== but; })[0];
    return m ? m.callSign : '';
  }

  // Puts a member in a slot of the selected net, the one it fills by itself or the first open one. False when it can't,
  // with the reason in the part of the page it was asked for in
  function keep(key, where) {
    if (!giveNet(selected)) { note(VOICE_ONLY, where); return false; }
    var net = comm().presets[selected].net, slot = -1;
    if (commSlotOf(net, key) >= 0) return true;
    netNow(selected).forEach(function (m, i) { if (m && m.key === key) slot = i; });
    if (slot < 0) slot = net.members.indexOf(null);
    if (slot < 0) { note('The net is full: 15 members besides this aircraft.', where); return false; }
    if (!plan(key, where)) return false;
    net.members[slot] = { callSign: key };
    return true;
  }

  // The others stay as they are when one is changed, so none of them takes the place left
  function setPrimary(key, on) {
    var net = comm().presets[selected].net, now = netNow(selected), slot = commSlotOf(net, key);
    if (!now[slot].own) {
      if (on && !now[slot].pri && now.filter(function (m) { return m && m.pri && !m.own && !m.fills; }).length >= PRI_MAX) {
        note('Seven members are primary already. Take one out first.', 'net');
        on = false;
      }
      net.members.forEach(function (w, i) { if (w && !now[i].own) w.pri = now[i].pri; });
    }
    net.members[slot].pri = on;
  }

  function setTeam(key, on) {
    var net = comm().presets[selected].net, w = net.members[commSlotOf(net, key)];
    if (on) delete w.team; else w.team = false;
  }

  function memberClicked(act, key) {
    note('');
    var net = comm().presets[selected].net;
    if (act === 'delete') {
      comm().members.splice(commMemberAt(comm(), key), 1);
      comm().presets.forEach(function (p) {
        p.net.members.forEach(function (w, i) { if (w && w.callSign === key) p.net.members[i] = null; });
      });
    } else if (act === 'net') {
      var slot = netOn(selected) ? commSlotOf(net, key) : -1;
      if (slot >= 0) net.members[slot] = null; else keep(key, 'members');
    } else {
      // One that wasn't in the net comes into it with only what was ticked
      var was = netNow(selected).filter(function (m) { return m && m.key === key; })[0] || { team: false, pri: false };
      if (keep(key, 'net')) {
        setTeam(key, act === 'team' ? !was.team : was.team);
        if (act === 'pri') setPrimary(key, !was.pri);
        else if (!was.key) net.members[commSlotOf(net, key)].pri = false;
      }
    }
    changed();
  }

  function addMember() {
    var name = commCallSign(el('commAddCallSign').value), idText = el('commAddId').value, id = commId(idText), at = liveWith(0, name), usual = open(name);
    note('');
    if (!name) { note(CALL_SIGN_RULE, 'members'); el('commAddCallSign').focus(); return; }
    if (idText && !id) { note(ID_RULE, 'members'); el('commAddId').focus(); return; }
    if (planned(name)) { note(name + ' is in the directory already.', 'members'); el('commAddCallSign').focus(); return; }
    if (idHolder(id)) { note('ID ' + id + ' is ' + idHolder(id) + "'s.", 'members'); el('commAddId').focus(); return; }
    if (comm().members.length >= COMM_MEMBERS) { note(FULL, 'members'); return; }
    id = at ? at[1] : id || (usual ? usual.id : '');
    commAddMember(comm(), name, id);
    var holder = liveWith(1, id);
    if (holder && holder[0] !== name && !comm().callSigns) note('ID ' + id + ' is ' + holder[0] + ' in this mission, which keeps its call sign.', 'members');
    if (addToNet && netOn(selected)) keep(name, 'members');
    el('commAddCallSign').value = '';
    el('commAddId').value = '';
    el('commAddCallSign').focus();
    changed();
  }

  function memberEntered(input) {
    var key = getData(input, 'mbr'), w = member(key), text = String(input.value || '').trim();
    if (!w) return;
    if (getData(input, 'mbr-field') === 'name') {
      note('');
      if (commSuffix(text) !== w.name && plan(key, 'members')) planned(key).name = commSuffix(text);
      return;
    }
    var take = function () { if (planned(key) !== w) comm().members.push(w); };
    if (!planned(key) && comm().members.length >= COMM_MEMBERS) { note(FULL, 'members'); return; }
    note('');
    if (getData(input, 'mbr-field') === 'id') {
      var id = commId(text);
      if (text && !id) note(ID_RULE, 'members');
      else if (idHolder(id, key)) note('ID ' + id + ' is ' + idHolder(id, key) + "'s.", 'members');
      else if (id !== w.id) { take(); w.id = id; }
      return;
    }
    var name = commCallSign(text);
    if (name === key) return;
    if (!name) { note(CALL_SIGN_RULE, 'members'); return; }
    if (planned(name)) { note(name + ' is in the directory already.', 'members'); return; }
    // One found by its call sign would be lost with another
    var at = matches().aircraft[key];
    take();
    if (at) w.id = at[1];
    w.callSign = name;
    comm().presets.forEach(function (p) {
      p.net.members.forEach(function (m) { if (m && m.callSign === key) m.callSign = name; });
    });
    eachNode('[data-mbr="' + key + '"]', function (e) { setData(e, 'mbr', name); });
  }

  function presetEntered(input) {
    var at = page * COMM_PAGE + parseInt(getData(input, 'comm-preset'), 10), p = comm().presets[at], f = getData(input, 'field');
    var text = String(input.value || '').trim();
    note('');
    if (f === 'unit') p.unit = commUnit(text);
    else if (f === 'callSign') {
      p.callSign = commCallSign(text);
      if (text && !p.callSign) note(CALL_SIGN_RULE);
    } else if (f === 'primary') p.primary = text === '' ? null : parseInt(text, 10);
    else {
      var value = text === '' ? null : commFreq(text, f);
      if (text !== '' && value === null) {
        note(BAND_NAMES[f] + ' is ' + COMM_BANDS[f].map(mhz).join(' to ') + ' MHz, in steps of 0.025.');
      } else {
        p[f] = value;
      }
    }
  }

  // The values entered are shown as they were taken, in the input being left too
  function entered(input, fn) {
    fn(input);
    window.fzaDtc.commChanged();
    setTimeout(function () {
      render();
      if (document.activeElement !== input) return;
      var f = getData(input, 'field');
      if (BAND_NAMES[f]) input.value = mhz(comm().presets[page * COMM_PAGE + parseInt(getData(input, 'comm-preset'), 10)][f]);
    }, 0);
  }

  document.addEventListener('change', function (ev) {
    var t = ev.target;
    if (!t || !t.closest || !t.closest('#panel-comms')) return;
    if (getData(t, 'comm-preset') !== '') entered(t, presetEntered);
    else if (getData(t, 'comm-suffix') !== '') entered(t, function () { comm().suffixes[parseInt(getData(t, 'comm-suffix'), 10)] = commSuffix(t.value); });
    else if (getData(t, 'mbr-field')) entered(t, memberEntered);
  });

  document.addEventListener('input', function (ev) {
    if (ev.target.id !== 'commSearch') return;
    search = String(ev.target.value || '').toUpperCase().trim();
    renderMembers(allMembers());
  });

  // Enter adds the member typed, and goes down a column of either table
  document.addEventListener('keydown', function (ev) {
    var t = ev.target;
    if (ev.key !== 'Enter' || !t || !t.closest || !t.closest('#panel-comms') || t.tagName !== 'INPUT') return;
    if (t.id === 'commAddCallSign' || t.id === 'commAddId') { ev.preventDefault(); addMember(); return; }
    var same = getData(t, 'mbr-field') ? '[data-mbr-field="' + getData(t, 'mbr-field') + '"]:not([readonly])' :
      getData(t, 'comm-suffix') !== '' ? '[data-comm-suffix]' : getData(t, 'field') ? '[data-comm-preset][data-field="' + getData(t, 'field') + '"]' : '';
    if (!same) return;
    ev.preventDefault();
    var all = Array.prototype.slice.call(document.querySelectorAll(same)), next = all[all.indexOf(t) + 1];
    if (next) next.focus(); else t.blur();
  });

  // Both lists start with the net's own members again
  function choose(p) {
    selected = p;
    el('commDirectory').parentNode.scrollTop = el('commAssign').parentNode.scrollTop = 0;
    render();
  }

  function select(target) {
    var row = target.closest ? target.closest('[data-comm-row]') : null;
    if (!row) return;
    var p = page * COMM_PAGE + parseInt(getData(row, 'comm-row'), 10);
    if (p !== selected) choose(p);
  }
  document.addEventListener('focusin', function (ev) { select(ev.target); });

  document.addEventListener('click', function (ev) {
    var target = ev.target;
    var find = function (sel) { return target.closest ? target.closest(sel) : null; };
    var save = find('[data-comm-save]');
    if (save) { copySave(saves[parseInt(getData(save, 'comm-save'), 10)]); return; }
    if (!find('#panel-comms')) return;
    select(target);
    if (getData(target, 'comm-page') !== '') {
      page = parseInt(getData(target, 'comm-page'), 10);
      note('');
      if (page === SUFFIX_PAGE) render(); else choose(page * COMM_PAGE);
      return;
    }
    if (getData(target, 'mbr-act')) { memberClicked(getData(target, 'mbr-act'), getData(target, 'mbr')); return; }
    if (target.id === 'btnCommCallSigns') { comm().callSigns = !comm().callSigns; note(''); changed(); return; }
    if (target.id === 'btnCommAdd') { addMember(); return; }
    if (target.id === 'btnCommAddNet') { addToNet = !addToNet; render(); return; }
    var option = getData(target, 'comm-option'), inRow = getData(target, 'comm-net') !== '', net = comm().presets[selected].net;
    if (!option && !inRow) return;
    note('');
    if (inRow || option === 'net') {
      net.on = !netOn(selected);
    } else {
      net.on = true;
      if (option === 'auto') net.auto = parseInt(getData(target, 'auto'), 10);
      if (option === 'ack') net.ack = !net.ack;
      if (option === 'retries') net.retries = parseInt(getData(target, 'retries'), 10);
      if (option === 'clear') net.members = dtcSlots(COMM_SLOTS);
    }
    changed();
  });

  // Another saved DTC's communications, from any map
  function modal(show) {
    var m = el('commModal');
    if (m) m.classList.toggle('visible', show);
  }

  function renderSaves(waiting) {
    el('commSaveList').innerHTML = saves.map(function (s, i) {
      return '<div class="save-entry" data-comm-save="' + i + '"><div class="name">' + escapeHtml(s.name) + '</div>' +
        '<div class="scope-badge">' + escapeHtml(s.scope || '') + '</div>' +
        '<div class="meta">' + escapeHtml((s.world || '') + (s.by ? ' - By ' + s.by : '')) + '</div></div>';
    }).join('') || '<div class="modal-hint">' + (waiting ? 'Reading the saved DTCs...' : 'No saved DTC has communications in it.') + '</div>';
  }

  function copySave(s) {
    if (!s) return;
    window.fzaDtc.setComm(commFromObject(s.comm));
    note('Copied from ' + s.name + '.');
    modal(false);
    render();
  }

  el('btnCommCopy').addEventListener('click', function () {
    saves = [];
    renderSaves(true);
    modal(true);
    callSQF('["comms"] call fza_mplanner_fnc_dtcSeed;');
  });
  el('btnCommModalClose').addEventListener('click', function () { modal(false); });
  el('btnCommClear').addEventListener('click', function () {
    window.fzaDtc.setComm(commEmpty());
    note('');
    render();
  });

  window.fzaComm = {
    render: render,
    receiveLive: function (payload) {
      if (!payload) return;
      if (Array.isArray(payload.own)) live.own = payload.own;
      live.aircraft = (Array.isArray(payload.aircraft) ? payload.aircraft : []).filter(function (a) { return Array.isArray(a) && a[0] && Array.isArray(a[2]); });
      if (Array.isArray(payload.defaults)) live.defaults = payload.defaults;
      if (Array.isArray(payload.suffixes)) live.suffixes = payload.suffixes;
      render();
    },
    receiveSaves: function (list) {
      saves = (Array.isArray(list) ? list : []).filter(function (s) { return s && !commIsEmpty(commFromObject(s.comm)); });
      renderSaves(false);
    },
    escape: function () {
      var m = el('commModal');
      if (!m || !m.classList.contains('visible')) return false;
      modal(false);
      return true;
    }
  };

  build();
  render();
}());
