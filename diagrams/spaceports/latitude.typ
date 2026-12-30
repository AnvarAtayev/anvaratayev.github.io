#import "@preview/cetz:0.5.0"
#import "@preview/astro:0.1.0": earth
#import cetz.draw: *
#import "sphere.typ": *

#set page(width: auto, height: auto, margin: 10pt, fill: none)
#set text(font: "Libertinus Serif", fill: black)

#let ink = black
#let equator-color = rgb("#1d4e89")
#let parallel-color = rgb("#f97316")
#let axis-color = black

#cetz.canvas({
  let R = 2.35
  let view-lat = 24deg
  let view-lon = 18deg
  let phi = 28.5deg
  let site-lon = view-lon + 28deg
  let equator-stroke = equator-color + 1pt
  let parallel-stroke = parallel-color + 1.05pt

  parallel(0deg, radius: R, view-lat: view-lat, view-lon: view-lon, stroke: equator-stroke, pass: "back")
  parallel(phi, radius: R, view-lat: view-lat, view-lon: view-lon, stroke: parallel-stroke, pass: "back")

  earth(center: (0, 0), radius: R, name: "")

  parallel(0deg, radius: R, view-lat: view-lat, view-lon: view-lon, stroke: equator-stroke, pass: "front")
  parallel(phi, radius: R, view-lat: view-lat, view-lon: view-lon, stroke: parallel-stroke, pass: "front")

  let north = sphere-point(90deg, 0deg, radius: R, view-lat: view-lat, view-lon: view-lon)
  let south = sphere-point(-90deg, 0deg, radius: R, view-lat: view-lat, view-lon: view-lon)
  line(
    (south.at(0), south.at(1) - 0.28),
    (north.at(0), north.at(1) + 0.38),
    stroke: axis-color + 0.7pt,
  )
  content((north.at(0) + 0.16, north.at(1) + 0.48), text(size: 8.5pt, fill: ink)[N], anchor: "west")

  let axis-pt = sphere-xyz(0, 0, calc.sin(phi), radius: R, view-lat: view-lat, view-lon: view-lon)
  let site = sphere-point(phi, site-lon, radius: R, view-lat: view-lat, view-lon: view-lon)
  line(
    (axis-pt.at(0), axis-pt.at(1)),
    (site.at(0), site.at(1)),
    stroke: (dash: "dashed", paint: parallel-color, thickness: 0.7pt),
  )
  let radius-label = (axis-pt.at(0) + 0.48, (axis-pt.at(1) + site.at(1)) / 2 + 0.40)
  content(
    radius-label,
    text(size: 8.5pt, fill: ink)[$R cos φ$],
    anchor: "west",
  )

  // Latitude arc along the site meridian, drawn just outside the globe.
  meridian(
    site-lon,
    start: 0deg,
    stop: phi,
    radius: R * 1.01,
    view-lat: view-lat,
    view-lon: view-lon,
    stroke: ink + 0.7pt,
    back-stroke: none,
    pass: "front",
  )

  let eq-site = sphere-point(0deg, site-lon, radius: R, view-lat: view-lat, view-lon: view-lon)
  let phi-label = sphere-point(phi / 2, site-lon, radius: R * 1.16, view-lat: view-lat, view-lon: view-lon)
  content((phi-label.at(0) + 0.12, phi-label.at(1)), text(size: 8.5pt, fill: ink)[$φ$], anchor: "west")

  circle((site.at(0), site.at(1)), radius: 0.075, fill: parallel-color, stroke: none)

  let site-east = sphere-point(phi, site-lon + 4deg, radius: R, view-lat: view-lat, view-lon: view-lon)
  let dx = site-east.at(0) - site.at(0)
  let dy = site-east.at(1) - site.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  line(
    (site.at(0) + ux * 0.12, site.at(1) + uy * 0.12),
    (site.at(0) + ux * 1.28, site.at(1) + uy * 1.28),
    stroke: parallel-color + 1.05pt,
    mark: (end: ">", fill: parallel-color, scale: 0.55),
  )
  content(
    (site.at(0) + ux * 1.28 + 0.12, site.at(1) + uy * 1.28 + 0.26),
    text(size: 9pt, fill: parallel-color)[$v(φ)$],
    anchor: "west",
  )

  content((R + 0.18, eq-site.at(1) - 0.08), text(size: 8.5pt, fill: equator-color)[equator], anchor: "west")
})
