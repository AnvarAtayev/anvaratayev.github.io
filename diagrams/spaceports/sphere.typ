// Orthographic sphere helpers used by the spaceport figures.
// The same geometry is proposed for the astro package: latitude parallels
// and launch orbits are not in astro 0.1.0.

#import "@preview/cetz:0.5.0"
#import cetz.draw: line

#let sphere-point(lat, lon, center: (0, 0), radius: 1, view-lat: 20deg, view-lon: 0deg) = {
  let x = calc.cos(lat) * calc.cos(lon)
  let y = calc.cos(lat) * calc.sin(lon)
  let z = calc.sin(lat)
  let xr = x * calc.cos(view-lon) + y * calc.sin(view-lon)
  let yr = -x * calc.sin(view-lon) + y * calc.cos(view-lon)
  (
    center.at(0) + radius * yr,
    center.at(1) + radius * (-xr * calc.sin(view-lat) + z * calc.cos(view-lat)),
    radius * (xr * calc.cos(view-lat) + z * calc.sin(view-lat)),
  )
}

#let sphere-xyz(x, y, z, center: (0, 0), radius: 1, view-lat: 20deg, view-lon: 0deg) = {
  let xr = x * calc.cos(view-lon) + y * calc.sin(view-lon)
  let yr = -x * calc.sin(view-lon) + y * calc.cos(view-lon)
  (
    center.at(0) + radius * yr,
    center.at(1) + radius * (-xr * calc.sin(view-lat) + z * calc.cos(view-lat)),
    radius * (xr * calc.cos(view-lat) + z * calc.sin(view-lat)),
  )
}

#let launch-direction(lat, lon, azimuth) = {
  let north = (
    -calc.sin(lat) * calc.cos(lon),
    -calc.sin(lat) * calc.sin(lon),
    calc.cos(lat),
  )
  let east = (-calc.sin(lon), calc.cos(lon), 0)
  (
    calc.cos(azimuth) * north.at(0) + calc.sin(azimuth) * east.at(0),
    calc.cos(azimuth) * north.at(1) + calc.sin(azimuth) * east.at(1),
    calc.cos(azimuth) * north.at(2) + calc.sin(azimuth) * east.at(2),
  )
}

#let _draw-curve(samples, hidden, stroke-front, stroke-back) = {
  let front = ()
  let back = ()
  for p in samples {
    let pt = (p.at(0), p.at(1))
    if hidden(p) {
      if front.len() >= 2 and stroke-front != none {
        line(..front, stroke: stroke-front)
      }
      front = ()
      back = back + (pt,)
    } else {
      if back.len() >= 2 and stroke-back != none {
        line(..back, stroke: stroke-back)
      }
      back = ()
      front = front + (pt,)
    }
  }
  if front.len() >= 2 and stroke-front != none {
    line(..front, stroke: stroke-front)
  }
  if back.len() >= 2 and stroke-back != none {
    line(..back, stroke: stroke-back)
  }
}

#let _back-stroke(stroke, back-stroke) = {
  if back-stroke == auto {
    (dash: "dashed", paint: stroke.paint.transparentize(35%), thickness: 0.65pt)
  } else {
    back-stroke
  }
}

#let parallel(
  lat,
  center: (0, 0),
  radius: 1,
  view-lat: 20deg,
  view-lon: 0deg,
  stroke: black + 0.8pt,
  back-stroke: auto,
  pass: "both",
) = {
  let samples = range(121).map(k => sphere-point(
    lat,
    360deg * k / 120,
    center: center,
    radius: radius,
    view-lat: view-lat,
    view-lon: view-lon,
  ))
  let hidden = p => p.at(2) < 0
  let back = _back-stroke(stroke, back-stroke)
  if pass == "back" {
    _draw-curve(samples, hidden, none, back)
  } else if pass == "front" {
    _draw-curve(samples, hidden, stroke, none)
  } else {
    _draw-curve(samples, hidden, stroke, back)
  }
}

#let launch-orbit(
  lat,
  lon,
  azimuth,
  center: (0, 0),
  radius: 1.2,
  planet-radius: 1,
  view-lat: 20deg,
  view-lon: 0deg,
  stroke: black + 0.9pt,
  back-stroke: auto,
  pass: "both",
) = {
  let r = (
    calc.cos(lat) * calc.cos(lon),
    calc.cos(lat) * calc.sin(lon),
    calc.sin(lat),
  )
  let v = launch-direction(lat, lon, azimuth)
  let samples = range(161).map(k => {
    let t = 360deg * k / 160
    sphere-xyz(
      calc.cos(t) * r.at(0) + calc.sin(t) * v.at(0),
      calc.cos(t) * r.at(1) + calc.sin(t) * v.at(1),
      calc.cos(t) * r.at(2) + calc.sin(t) * v.at(2),
      center: center,
      radius: radius,
      view-lat: view-lat,
      view-lon: view-lon,
    )
  })
  let hidden = p => {
    let dx = p.at(0) - center.at(0)
    let dy = p.at(1) - center.at(1)
    p.at(2) < 0 and calc.sqrt(dx * dx + dy * dy) < planet-radius * 0.995
  }
  let back = _back-stroke(stroke, back-stroke)
  if pass == "back" {
    _draw-curve(samples, hidden, none, back)
  } else if pass == "front" {
    _draw-curve(samples, hidden, stroke, none)
  } else {
    _draw-curve(samples, hidden, stroke, back)
  }
}
