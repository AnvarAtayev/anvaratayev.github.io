#import "@preview/cetz:0.5.0"
#import "@preview/astro:0.1.0": earth
#import cetz.draw: *
#import "sphere.typ": *

#set page(width: auto, height: auto, margin: 10pt, fill: white)
#set text(font: "Libertinus Serif", fill: rgb("#1e293b"))

#let ink = rgb("#1e293b")
#let equator-color = rgb("#1d4e89")
#let site-color = rgb("#b45309")
#let orbit-color = rgb("#0f766e")

#let profile(title, azimuth, inclination-label, origin, view-offset: 0deg) = {
  let R = 1.85
  let view-lat = 22deg
  let site-lat = 28.5deg
  let site-lon = 8deg
  let view-lon = site-lon + view-offset
  let orbit-r = R * 1.18
  let orbit-stroke = orbit-color + 1.15pt
  let equator-stroke = equator-color.transparentize(15%) + 0.75pt

  group({
    translate(origin)

    launch-orbit(
      site-lat,
      site-lon,
      azimuth,
      radius: orbit-r,
      planet-radius: R,
      view-lat: view-lat,
      view-lon: view-lon,
      stroke: orbit-stroke,
      pass: "back",
    )
    parallel(
      0deg,
      radius: R,
      view-lat: view-lat,
      view-lon: view-lon,
      stroke: equator-stroke,
      pass: "back",
    )

    earth(center: (0, 0), radius: R, name: "")

    parallel(
      0deg,
      radius: R,
      view-lat: view-lat,
      view-lon: view-lon,
      stroke: equator-stroke,
      pass: "front",
    )
    launch-orbit(
      site-lat,
      site-lon,
      azimuth,
      radius: orbit-r,
      planet-radius: R,
      view-lat: view-lat,
      view-lon: view-lon,
      stroke: orbit-stroke,
      pass: "front",
    )

    let site = sphere-point(site-lat, site-lon, radius: R, view-lat: view-lat, view-lon: view-lon)
    let r = (
      calc.cos(site-lat) * calc.cos(site-lon),
      calc.cos(site-lat) * calc.sin(site-lon),
      calc.sin(site-lat),
    )
    let v = launch-direction(site-lat, site-lon, azimuth)
    let tip = sphere-xyz(
      calc.cos(22deg) * r.at(0) + calc.sin(22deg) * v.at(0),
      calc.cos(22deg) * r.at(1) + calc.sin(22deg) * v.at(1),
      calc.cos(22deg) * r.at(2) + calc.sin(22deg) * v.at(2),
      radius: R * 1.10,
      view-lat: view-lat,
      view-lon: view-lon,
    )
    line(
      (site.at(0), site.at(1)),
      (tip.at(0), tip.at(1)),
      stroke: orbit-color + 1.15pt,
      mark: (end: ">", fill: orbit-color, scale: 0.55),
    )
    circle((site.at(0), site.at(1)), radius: 0.075, fill: site-color, stroke: white + 0.6pt)

    content((R + 0.55, 0.28), text(size: 11pt, fill: ink, weight: "bold")[#title], anchor: "west")
    content((R + 0.55, -0.28), text(size: 10pt, fill: ink)[#inclination-label], anchor: "west")
  })
}

#cetz.canvas({
  profile([Due east], 90deg, [$A = 90 degree$, $i = 28.5 degree$], (0, 0))
  profile([Northeast], 45deg, [$A = 45 degree$, $i = 51.6 degree$], (0, -5.3))
  profile([Due south], 180deg, [$A = 180 degree$, $i = 90 degree$], (0, -10.6), view-offset: -48deg)
})
