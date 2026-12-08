// Stacja asystenta głosowego: styl „stare radio”, biel i beż
// Wersja v0 (szkic koncepcyjny). Wymiary oznaczone "DO ZMIERZENIA" trzeba potwierdzić suwmiarką.
// Drukarka: Bambu Lab P2S (stół 256 x 256 x 256 mm). Materiał: PETG.
//
// Eksport jednej części:  openscad -D 'part="hub_body"' -o hub_body.stl stacja.scad
// Części: assembly | plinth_left | plinth_center | plinth_right | connector
//         hub_body | hub_back | hub_top | hub_bezel | hub_grille_azur
//
// Układ osi: X = szerokość (lewo-prawo), Y = głębokość (0 = przód), Z = wysokość.

part = "assembly";
grille_style = "azur";   // "azur" = drukowana kratka art déco, bez tkaniny | "fabric" = tkanina + ramka
$fn = 64;

// ---------- wymiary elementów kupionych (mm) ----------
spk_w = 140; spk_d = 197; spk_h = 226;        // Edifier R980T (dane sklepów)
rs_dia = 100; rs_h = 22;                        // ReSpeaker XVF3800 USB w obudowie: DO ZMIERZENIA
pi_len = 85; pi_wid = 56;                       // Raspberry Pi 4/5
pi_holes = [[3.5, 3.5], [61.5, 3.5], [3.5, 52.5], [61.5, 52.5]]; // [wzdłuż, w poprzek], od strony karty SD
strip_l = 160; strip_w = 55; strip_h = 42;      // listwa 3-gniazdowa: DO ZMIERZENIA
sos_hole = 46;                                  // otwór montażowy przycisku 60 mm: DO ZMIERZENIA

// ---------- parametry projektu ----------
wall = 3;          // grubość ścianek
r = 16;            // promień zaokrągleń (wygląd „radia”)
gap = 8;           // odstęp kolumna–moduł (odsprzężenie drgań)
margin = 10;       // margines cokołu
hub_w = 180; hub_d = 210; hub_h = 180;
pl_h = 22;         // wysokość cokołu
pl_d = 250;        // głębokość cokołu (z kanałem kablowym za kolumnami)
bed_depth = 2;     // wgłębienie „łóżka” pod kolumnę
groove_y = 228; groove_w = 16; groove_dep = 12;   // kanał kablowy z tyłu
pilot = 2.6;       // otwór pod wkręt samogwintujący M3 do tworzyw
pilot_pi = 2.2;    // otwór pod wkręt M2.5 do Pi

seg_side = margin + spk_w + gap;      // szerokość segmentu bocznego cokołu
total_w = 2 * seg_side + hub_w;

// kolory podglądu
c_white = [0.96, 0.96, 0.94];
c_beige = [0.87, 0.80, 0.66];
c_fabric = [0.80, 0.72, 0.58];

// ---------- pomocnicze ----------
module rbox(s, rr) {   // prostopadłościan z zaokrąglonymi pionowymi i górnymi krawędziami, płaskie dno
  hull() for (x = [rr, s.x - rr]) for (y = [rr, s.y - rr]) {
    translate([x, y, 0]) cylinder(r = rr, h = s.z - rr);
    translate([x, y, s.z - rr]) sphere(r = rr);
  }
}
module rrect(s, rr) {  // płaski prostokąt z zaokrąglonymi rogami
  hull() for (x = [rr, s.x - rr]) for (y = [rr, s.y - rr]) translate([x, y, 0]) cylinder(r = rr, h = s.z);
}
module slots(n, w, l, pitch, h) { for (i = [0 : n - 1]) translate([i * pitch, 0, 0]) rrect([w, l, h], w / 2 - 0.01); }

// ---------- cokół ----------
connector_pos_y = [40, 160];
module plinth_segment(w, has_bed, bed_x, is_center) {
  difference() {
    rrect([w, pl_d, pl_h], 6);
    if (has_bed) translate([bed_x - 1, margin - 1, pl_h - bed_depth]) cube([spk_w + 2, spk_d + 2, bed_depth + 1]);
    // kanał kablowy przez całą szerokość
    translate([-1, groove_y, pl_h - groove_dep]) cube([w + 2, groove_w, groove_dep + 1]);
    // przepust kabli z kanału do „łóżka” kolumny
    if (has_bed) translate([bed_x + spk_w / 2 - 15, margin + spk_d - 5, pl_h - groove_dep]) cube([30, groove_y - margin - spk_d + 6, groove_dep + 1]);
    if (is_center) {
      // gniazdo pod moduł (1,5 mm, ustala położenie)
      translate([-0.5, margin - 0.5, pl_h - 1.5]) rrect([hub_w + 1, hub_d + 1, 2], r);
      // wentylacja pod Raspberry Pi
      translate([hub_w / 2 - 40, hub_d - 95, -1]) slots(9, 5, 70, 10, pl_h + 2);
    }
  }
}
module connector_pocket(x) { for (y = connector_pos_y) translate([x - 25, y, -1]) cube([50, 40, 5]); }
module connector_holes(x) {
  for (y = connector_pos_y) for (dx = [-15, 15]) for (dy = [10, 30])
    translate([x + dx, y + dy, -1]) cylinder(d = pilot, h = 14);
}
module plinth_left() {
  difference() {
    plinth_segment(seg_side, true, margin, false);
    connector_pocket(seg_side); connector_holes(seg_side);
  }
}
module plinth_right() {
  difference() {
    plinth_segment(seg_side, true, gap, false);
    connector_pocket(0); connector_holes(0);
  }
}
module plinth_center() {
  difference() {
    plinth_segment(hub_w, false, 0, true);
    connector_pocket(0); connector_holes(0);
    connector_pocket(hub_w); connector_holes(hub_w);
  }
}
module connector() {   // płytka łącząca segmenty od spodu (4 sztuki)
  difference() {
    rrect([50, 40, 4], 4);
    for (dx = [10, 40]) for (dy = [10, 30]) translate([dx, dy, -1]) cylinder(d = 3.4, h = 6);
  }
}

// ---------- moduł centralny („radio”) ----------
win = [hub_w - 50, 70];          // okno maskownicy z przodu (szer., wys.)
win_z = 70;                      // dolna krawędź okna
rs_y = hub_d / 2 - 10;           // położenie ReSpeakera (środek)
pi_y0 = hub_d - wall - pi_len - 3;
pi_x0 = hub_w / 2 - pi_wid / 2 + 20;

module hub_body() {
  difference() {
    union() {
      difference() {
        rbox([hub_w, hub_d, hub_h], r);
        translate([wall, wall, wall]) rbox([hub_w - 2 * wall, hub_d - 2 * wall, hub_h - 2 * wall], r - wall);
      }
      // tuleja i półka pod ReSpeakera
      translate([hub_w / 2, rs_y, hub_h - wall - rs_h - 4]) difference() {
        cylinder(d = rs_dia + 8, h = rs_h + 4 + wall - 0.5);
        translate([0, 0, -1]) cylinder(d = rs_dia - 12, h = 10);
        translate([0, 0, 3]) cylinder(d = rs_dia + 2, h = rs_h + 10);
      }
      // słupki pod Pi
      for (h = pi_holes) translate([pi_x0 + h[1], pi_y0 + h[0], 0]) cylinder(d = 6, h = wall + 8);
      // prowadnice listwy zasilającej
      for (y = [48, 50 + strip_w + 2]) translate([hub_w / 2 - strip_l / 2, y, 0]) cube([strip_l, 2, wall + 10]);
      // tulejki na wkręty panelu tylnego
      for (x = [wall + 8, hub_w - wall - 8]) for (z = [wall + 12, hub_h - wall - 22])
        translate([x, hub_d - wall - 12, z]) rotate([-90, 0, 0]) cylinder(d = 9, h = 12);
    }
    // otwór z tyłu (zamykany panelem)
    translate([wall + 14, hub_d - wall - 1, wall + 4]) cube([hub_w - 2 * wall - 28, wall + 2, hub_h - 2 * wall - 36]);
    // otwór w górze pod kratkę ReSpeakera
    translate([hub_w / 2, rs_y, hub_h - wall - 2]) cylinder(d = rs_dia + 4, h = wall + 20);
    // okno maskownicy z przodu
    translate([(hub_w - win[0]) / 2, -1, win_z]) rotate([-90, 0, 0]) translate([0, -win[1], 0]) rrect([win[0], win[1], wall + 2], 10);
    // przycisk SOS: zaślepka do wyłamania (zostaje 0,6 mm)
    translate([hub_w / 2, wall - 0.6 + 0.01, 38]) rotate([-90, 0, 0]) cylinder(d = sos_hole, h = 10);
    translate([hub_w / 2, -1, 38]) rotate([-90, 0, 0]) difference() { cylinder(d = sos_hole + 0.8, h = wall + 2); translate([0, 0, -1]) cylinder(d = sos_hole, h = wall + 4); }
    // wentylacja w dnie pod Pi
    translate([hub_w / 2 - 40, hub_d - 95, -1]) slots(9, 5, 70, 10, wall + 2);
    // otwory pod wkręty Pi
    for (h = pi_holes) translate([pi_x0 + h[1], pi_y0 + h[0], 2]) cylinder(d = pilot_pi, h = wall + 10);
    // otwory w tulejkach panelu tylnego
    for (x = [wall + 8, hub_w - wall - 8]) for (z = [wall + 12, hub_h - wall - 22])
      translate([x, hub_d - wall - 14, z]) rotate([-90, 0, 0]) cylinder(d = pilot, h = 20);
  }
  // pionowe żeberka w oknie (styl radiowy, za nimi tkanina)
  if (grille_style == "fabric") for (i = [1 : 9]) translate([(hub_w - win[0]) / 2 + i * win[0] / 10 - 1.5, 0, win_z]) cube([3, wall, win[1]]);
}

module hub_back() {   // panel tylny, przykręcany 4 wkrętami
  bw = hub_w - 2 * wall - 4; bh = hub_h - 2 * wall - 14;
  difference() {
    rrect([bw, bh, 2.5], 6);
    for (x = [wall + 8, hub_w - wall - 8]) for (z = [wall + 12, hub_h - wall - 22])
      translate([x - wall - 2, z - wall - 4, -1]) cylinder(d = 3.4, h = 5);
    // wentylacja
    translate([bw / 2 - 45, bh - 60, -1]) slots(10, 5, 40, 10, 5);
    // wycięcie na kable (zasilanie, RCA) przy dolnej krawędzi
    translate([bw / 2 - 30, -1, -1]) rrect([60, 26, 5], 6);
  }
}

module hub_top() {    // kratka nad ReSpeakerem: otwory heksagonalne + szczeliny na pierścień LED
  difference() {
    union() {
      cylinder(d = rs_dia + 12, h = 1.6);                 // kołnierz
      translate([0, 0, -wall]) cylinder(d = rs_dia + 3.4, h = wall);   // wpust
    }
    for (x = [-36 : 9 : 36]) for (y = [-36 : 7.8 : 36])
      let(xx = x + ((round(y / 7.8) % 2) ? 4.5 : 0))
        if (sqrt(xx * xx + y * y) < rs_dia / 2 - 14) translate([xx, y, -5]) cylinder(d = 5, h = 10, $fn = 6);
    for (a = [0 : 15 : 359]) rotate(a) translate([rs_dia / 2 - 8, 0, -5]) cube([5, 2, 10], center = true);
  }
}

module hub_bezel() {  // biała ramka dociskająca tkaninę do okna maskownicy
  difference() {
    rrect([win[0] + 16, win[1] + 16, 2.5], 14);
    translate([8, 8, -1]) rrect([win[0], win[1], 5], 10);
  }
}

module hub_grille_azur() {  // ażurowa kratka „sunburst” wkładana w okno (zamiast tkaniny i ramki)
  W = win[0]; H = win[1];
  cx = W / 2; cy = -14;                 // środek promieni pod dolną krawędzią okna
  difference() {
    rrect([W + 16, H + 16, 3], 14);
    translate([8, 8, -1]) intersection() {
      rrect([W, H, 5], 10);
      difference() {
        for (a = [12 : 12 : 168]) let(a1 = a - 4, a2 = a + 4)
          linear_extrude(5) polygon([
            [cx + 16 * cos(a1), cy + 16 * sin(a1)], [cx + 220 * cos(a1), cy + 220 * sin(a1)],
            [cx + 220 * cos(a2), cy + 220 * sin(a2)], [cx + 16 * cos(a2), cy + 16 * sin(a2)]]);
        for (rr = [30 : 16 : 120]) translate([cx, cy, -1]) difference() {   // łuki (żeberka poprzeczne)
          cylinder(r = rr + 1.5, h = 7, $fn = 128); translate([0, 0, -1]) cylinder(r = rr - 1.5, h = 9, $fn = 128);
        }
      }
    }
  }
}

// ---------- złożenie (podgląd) ----------
module speaker_dummy() { color([0.15, 0.15, 0.15]) cube([spk_w, spk_d, spk_h]); }

module assembly() {
  color(c_white) {
    plinth_left();
    translate([seg_side, 0, 0]) plinth_center();
    translate([seg_side + hub_w, 0, 0]) plinth_right();
  }
  translate([margin, margin, pl_h - bed_depth]) speaker_dummy();
  translate([seg_side + hub_w + gap, margin, pl_h - bed_depth]) speaker_dummy();
  translate([seg_side, margin, pl_h - 1.5]) {
    color(c_beige) hub_body();
    if (grille_style == "fabric") {
      color(c_fabric) translate([(hub_w - win[0]) / 2, wall + 0.2, win_z]) cube([win[0], 0.5, win[1]]);
      color(c_white) translate([(hub_w - win[0]) / 2 - 8, 0, win_z - 8]) rotate([90, 0, 0]) hub_bezel();
    } else {
      color(c_white) translate([(hub_w - win[0]) / 2 - 8, 0, win_z - 8]) rotate([90, 0, 0]) hub_grille_azur();
    }
    color(c_white) translate([hub_w / 2, rs_y, hub_h]) hub_top();
  }
}

if (part == "assembly") assembly();
else if (part == "plinth_left") plinth_left();
else if (part == "plinth_center") plinth_center();
else if (part == "plinth_right") plinth_right();
else if (part == "connector") connector();
else if (part == "hub_body") hub_body();
else if (part == "hub_back") hub_back();
else if (part == "hub_top") hub_top();
else if (part == "hub_bezel") hub_bezel();
else if (part == "hub_grille_azur") hub_grille_azur();

echo(str("Szerokość całej stacji: ", total_w, " mm, głębokość: ", pl_d, " mm, wysokość: ", pl_h + spk_h - bed_depth, " mm"));
