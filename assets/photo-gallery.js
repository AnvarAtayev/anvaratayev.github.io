// Justified rows for the Photos page. Proportions stay intact: a row shares
// one height, and a short last row is not stretched to the width of the page.
(function (root, factory) {
  var api = factory();
  if (typeof module === "object" && module.exports) module.exports = api;
  if (typeof document === "undefined") return;
  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", function () { api.mount(document); });
  } else {
    api.mount(document);
  }
})(typeof globalThis !== "undefined" ? globalThis : this, function () {
  function layoutRows(photos, containerWidth, targetHeight, gap) {
    var width = Math.floor(containerWidth);
    if (!(width > gap) || !(targetHeight > 0) || !photos || !photos.length) return [];

    var usable = [];
    for (var i = 0; i < photos.length; i++) {
      var photo = photos[i];
      var aspect = photo.width / photo.height;
      if (photo.width > 0 && photo.height > 0 && isFinite(aspect)) {
        usable.push({ index: i, aspect: aspect });
      }
    }

    var maxHeight = targetHeight * 1.35;
    var rows = [];
    var current = [];

    function justifiedHeight(items) {
      var aspectSum = 0;
      for (var i = 0; i < items.length; i++) aspectSum += items[i].aspect;
      var gaps = gap * Math.max(0, items.length - 1);
      return (width - gaps) / aspectSum;
    }

    function rowWidthAt(items, height) {
      var sum = 0;
      for (var i = 0; i < items.length; i++) sum += height * items[i].aspect;
      return sum + gap * Math.max(0, items.length - 1);
    }

    function commit(items) {
      var natural = rowWidthAt(items, targetHeight);
      var fitted = justifiedHeight(items);
      var height = targetHeight;
      var justify = false;
      if (natural > width + 0.5) {
        height = fitted;
        justify = true;
      } else if (natural >= width * 0.72 && fitted <= maxHeight) {
        height = fitted;
        justify = true;
      }
      var laid = [];
      for (var i = 0; i < items.length; i++) {
        laid.push({
          index: items[i].index,
          width: height * items[i].aspect,
          height: height
        });
      }
      rows.push({ justify: justify, height: height, items: laid });
    }

    for (var n = 0; n < usable.length; n++) {
      var photo = usable[n];
      if (!current.length) {
        current.push(photo);
        continue;
      }
      var trial = current.concat([photo]);
      if (justifiedHeight(trial) < targetHeight * 0.8) {
        commit(current);
        current = [photo];
      } else {
        current = trial;
      }
    }
    if (current.length) commit(current);
    return rows;
  }

  function assignWidths(items, containerWidth, gap, justify) {
    var width = Math.floor(containerWidth);
    var gaps = gap * Math.max(0, items.length - 1);
    var budget = Math.max(items.length, width - gaps);
    var widths = [];
    var sum = 0;
    for (var i = 0; i < items.length; i++) {
      var px = Math.max(1, Math.round(items[i].width));
      widths.push(px);
      sum += px;
    }
    if (sum > budget) {
      var scale = budget / sum;
      sum = 0;
      for (var j = 0; j < widths.length; j++) {
        widths[j] = Math.max(1, Math.floor(widths[j] * scale));
        sum += widths[j];
      }
    }
    if (justify) {
      var extra = budget - sum;
      if (extra > items.length) extra = 0;
      var k = 0;
      while (extra > 0) {
        widths[k % widths.length] += 1;
        extra -= 1;
        k += 1;
      }
    }
    return widths;
  }

  function targetFor(containerWidth) {
    if (containerWidth < 420) return 150;
    if (containerWidth < 720) return 190;
    return 220;
  }

  function readGap(grid) {
    var raw = window.getComputedStyle(grid).rowGap || window.getComputedStyle(grid).gap;
    var gap = parseFloat(raw);
    return gap >= 0 && isFinite(gap) ? gap : 4;
  }

  function layout(grid) {
    var links = Array.prototype.slice.call(grid.querySelectorAll("a.photo"));
    if (!links.length) return;
    var container = grid.clientWidth;
    if (container < 2) return;
    var gap = readGap(grid);
    var photos = links.map(function (link) {
      return { width: Number(link.dataset.w), height: Number(link.dataset.h) };
    });
    var rows = layoutRows(photos, container, targetFor(container), gap);
    rows.forEach(function (row) {
      var height = Math.max(1, Math.round(row.height));
      var sized = row.items.map(function (item) {
        var photo = photos[item.index];
        return { index: item.index, width: height * (photo.width / photo.height), height: height };
      });
      var widths = assignWidths(sized, container, gap, row.justify);
      for (var i = 0; i < sized.length; i++) {
        var link = links[sized[i].index];
        link.style.flex = "0 0 auto";
        link.style.width = widths[i] + "px";
        link.style.height = height + "px";
      }
    });
  }

  function openView(dialog, link) {
    var img = dialog.querySelector("img");
    var thumb = link.querySelector("img");
    var alt = thumb ? thumb.alt : "";
    img.src = link.href;
    img.alt = alt;
    dialog.setAttribute("aria-label", alt || "Photograph");
    dialog._opener = link;
    if (typeof dialog.showModal === "function" && !dialog.open) dialog.showModal();
    var close = dialog.querySelector(".photo-view-close");
    if (close) close.focus();
  }

  function setup(gallery) {
    var grid = gallery.querySelector("[data-photo-grid]");
    var dialog = gallery.querySelector("[data-photo-view]");
    if (!grid || !dialog) return;
    var scheduled = 0;
    function run() {
      scheduled = 0;
      layout(grid);
    }
    function schedule() {
      if (scheduled) return;
      scheduled = window.requestAnimationFrame(run);
    }
    schedule();
    if (typeof ResizeObserver === "function") {
      var observer = new ResizeObserver(schedule);
      observer.observe(grid);
    } else {
      window.addEventListener("resize", schedule);
    }
    grid.addEventListener("click", function (event) {
      var link = event.target.closest("a.photo");
      if (!link || !grid.contains(link)) return;
      event.preventDefault();
      openView(dialog, link);
    });
    dialog.addEventListener("click", function (event) {
      if (event.target.closest(".photo-view-close")) {
        dialog.close();
        return;
      }
      var rect = dialog.getBoundingClientRect();
      var inside = rect.top <= event.clientY && event.clientY <= rect.bottom &&
        rect.left <= event.clientX && event.clientX <= rect.right;
      if (!inside) dialog.close();
    });
    dialog.addEventListener("close", function () {
      var opener = dialog._opener;
      var img = dialog.querySelector("img");
      img.removeAttribute("src");
      img.alt = "";
      if (opener && typeof opener.focus === "function") opener.focus();
    });
  }

  function mount(doc) {
    var galleries = doc.querySelectorAll("[data-photo-gallery]");
    for (var i = 0; i < galleries.length; i++) setup(galleries[i]);
  }

  return { layoutRows: layoutRows, assignWidths: assignWidths, targetFor: targetFor, mount: mount };
});
