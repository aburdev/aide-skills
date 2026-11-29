/* Helper for the mockup pages (aide). This file is not part of the design. Do not edit it per project.
   - Sets the size of each frame from data-w and data-h, and draws the fold line from data-fold.
   - ?frame=<id> shows one frame alone, at its exact size (for screenshots and the PNG export).
   - ?theme=dark starts in the dark theme. A switch shows when <html data-themes="light dark">. */
(function () {
  var params = new URLSearchParams(window.location.search);
  var root = document.documentElement;
  if (params.get('theme')) root.setAttribute('data-theme', params.get('theme'));

  function screenOf(frame) {
    return frame.querySelector(':scope > .screen');
  }

  function sizeFrames(withFold) {
    var frames = document.querySelectorAll('.frame');
    for (var i = 0; i < frames.length; i++) {
      var frame = frames[i];
      var screen = screenOf(frame);
      if (!screen) continue;
      var w = frame.getAttribute('data-w');
      var h = frame.getAttribute('data-h');
      var fold = frame.getAttribute('data-fold');
      if (w) screen.style.width = w + 'px';
      if (h) screen.style.height = h + 'px';
      if (withFold && fold) {
        var line = document.createElement('div');
        line.className = 'sheet-fold';
        line.setAttribute('aria-hidden', 'true');
        line.style.top = fold + 'px';
        screen.appendChild(line);
      }
      var caption = frame.querySelector(':scope > figcaption');
      if (withFold && caption && frame.id) {
        var link = document.createElement('a');
        link.href = '?frame=' + encodeURIComponent(frame.id);
        link.textContent = 'Open alone';
        caption.appendChild(link);
      }
    }
  }

  function showSolo(id) {
    var frame = document.getElementById(id);
    var screen = frame && screenOf(frame);
    if (!screen) return false;
    document.body.className = 'sheet-solo';
    document.body.replaceChildren(screen);
    return true;
  }

  function addThemeSwitch() {
    var themes = (root.getAttribute('data-themes') || '').split(/\s+/);
    if (themes.indexOf('dark') < 0) return;
    var button = document.createElement('button');
    button.type = 'button';
    button.className = 'sheet-theme';
    function label() {
      button.textContent = root.getAttribute('data-theme') === 'dark' ? 'Light theme' : 'Dark theme';
    }
    button.addEventListener('click', function () {
      if (root.getAttribute('data-theme') === 'dark') root.removeAttribute('data-theme');
      else root.setAttribute('data-theme', 'dark');
      label();
    });
    label();
    document.body.appendChild(button);
  }

  function setup() {
    var solo = params.get('frame');
    sizeFrames(!solo);
    if (solo && showSolo(solo)) return;
    addThemeSwitch();
  }

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', setup);
  else setup();
})();
