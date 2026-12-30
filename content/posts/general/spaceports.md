---
title: "Spaceports"
date: 2026-12-30
math: true
tags: 'general'
draft: true
summary: "A world map of orbital launch sites, and short notes on why they sit near water and why latitude matters."
---
Spaceports are the places rockets leave Earth from {{< cite "WikiSpaceport" >}}. Most orbital sites sit on a coast, so spent stages fall into the sea, and several of the busiest ones lie close enough to the equator to pick up a little extra speed from the Earth's rotation {{< cite "NASALaunchSites" >}}.

The map below shows orbital launch sites around the world on a Natural Earth projection, so every site is visible at once {{< cite "WikiLaunchSites" >}}. Filled markers are sites still in use. Open markers are earlier orbital sites. Hover or tap a marker for the name, and drag or scroll to zoom in on a cluster.

{{< spaceport-map id="spaceport-map" >}}

## Near the water

A launch does not end at the pad. Spent stages fall along the flight path, and a failed vehicle can break up over the same corridor. The launch site therefore needs a clear path downrange, so the rocket does not fly over towns {{< cite "NASALaunchSites" >}}. A coast puts that path over the sea. Ships and aircraft in the hazard area are cleared before liftoff {{< cite "NASARangeSafety" >}}.

For a site licensed in the United States, the flight corridor is reviewed for public risk, including an overflight exclusion zone where that risk would be too high if people were present {{< cite "FAALaunchSite" >}}. Open water keeps most of the corridor empty. An east coast suits the usual eastward launch, which also picks up the Earth's rotation. A polar launch heads north or south, so Vandenberg flies out over the Pacific.

Some sites on the map are inland, including Baikonur and Jiuquan. They use sparsely populated land downrange for the same reason.

## Latitude and launch

Latitude $\varphi$ is the angle north or south of the equator, from $0^\circ$ at the equator to $90^\circ$ at the poles {{< cite "WikiLatitude" >}}. A site at latitude $\varphi$ lies on a circle of radius $R\cos\varphi$ about the Earth's axis, so the ground there moves east more slowly than at the equator.

Earth turns once relative to the stars in a sidereal day of about $86164$ seconds {{< cite "WikiEarthRotation" >}}. Taking the equatorial radius as $R = 6378.137\,\mathrm{km}$ {{< cite "NASAEarthFactSheet" >}}, the eastward speed on the equator is

\\[ v_{\mathrm{eq}} = \frac{2\pi R}{T} \approx 465~\mathrm{m/s}. \\]

At latitude $\varphi$ that speed is

\\[ v(\varphi) = v_{\mathrm{eq}}\cos\varphi. \\]

{{< tmfigure src="/images/posts/general/spaceports/latitude.svg" width="100%" style="max-width: 26rem;" dark-invert="true" alt="Earth with the rotation axis, the equator, and the parallel at latitude phi. A site on that parallel moves east at speed v of phi, and the parallel has radius R cosine phi." >}}The orange circle is the parallel at latitude $\varphi$. A site on it moves east at speed $v(\varphi)$, on a circle of radius $R\cos\varphi$.{{< /tmfigure >}}

A few sites from the map give the scale of the effect:

| Site | Latitude | Eastward speed |
| --- | --- | --- |
| Guiana Space Centre | $5.2^\circ$ | $463\,\mathrm{m\,s^{-1}}$ |
| Cape Canaveral | $28.5^\circ$ | $409\,\mathrm{m\,s^{-1}}$ |
| Baikonur Cosmodrome | $46.0^\circ$ | $323\,\mathrm{m\,s^{-1}}$ |
| Plesetsk Cosmodrome | $62.9^\circ$ | $212\,\mathrm{m\,s^{-1}}$ |

Low Earth orbit needs about $7.8\,\mathrm{km\,s^{-1}}$ relative to the centre of the Earth {{< cite "NASALaunchSites" >}}. An eastward launch keeps the ground speed, so a pad near the equator needs a little less extra speed than a pad farther north or south. A westward launch has to cancel that speed first.

Latitude also limits the orbit itself. Orbital inclination $i$ is the angle between the orbit plane and the equator {{< cite "WikiOrbitalInclination" >}}. Every orbit plane passes through the centre of the Earth, so a launch from latitude $\varphi$ cannot enter an orbit with $i < \lvert\varphi\rvert$ unless the plane is changed later. If $A$ is the launch azimuth, measured clockwise from north, then {{< cite "Robertson1968" >}}

\\[ \cos i = \cos\varphi \sin A. \\]

Since $\sin A \le 1$, this gives $i \ge \lvert\varphi\rvert$. A launch due east, $A = 90^\circ$, reaches the smallest possible inclination, $i = \lvert\varphi\rvert$.

{{< tmfigure src="/images/posts/general/spaceports/launch-profiles.svg" width="100%" style="max-width: 28rem;" dark-invert="true" alt="Three launches from 28.5 degrees north. Due east gives inclination 28.5 degrees, a northeast launch gives about 51.6 degrees, and a southward launch gives a polar orbit of inclination 90 degrees." >}}Launches from $28.5^\circ$ north. Due east gives the lowest inclination this latitude can reach. A northeast launch raises the inclination. A southward launch enters a polar orbit.{{< /tmfigure >}}

That constraint matters most for geostationary orbit: a circular equatorial orbit whose period is one sidereal day, so the satellite stays above one point on the equator {{< cite "WikiGeostationaryOrbit" >}}. From a site away from the equator, the rocket first enters an inclined transfer orbit and must then turn the plane by about $\varphi$. For a pure plane change through an angle $\Delta i$ at speed $v$, the required change in velocity is {{< cite "WikiInclinationChange" >}}

\\[ \Delta v = 2v\sin\frac{\Delta i}{2}. \\]

At geostationary altitude the orbital speed is about $3.07\,\mathrm{km\,s^{-1}}$, so a $28.5^\circ$ correction costs about $1.5\,\mathrm{km\,s^{-1}}$ if it is done as a pure plane change. In practice the turn is combined with the burn that circularises the orbit, which costs less, but the penalty remains {{< cite "WikiGTO" >}}. This is one reason a near-equatorial site such as Kourou is well placed for geostationary launches.

High latitude is still useful. Polar orbits have inclination near $90^\circ$, and those launches head north or south rather than east. For them the equatorial speed boost is small, and the more important constraint is a clear flight path, often out over the sea {{< cite "NASALaunchSites" >}}.

{{< bibliography >}}
