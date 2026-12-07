// Fills the route list from models/stops.json, which src/site_export.py writes in the book repo.
(function () {
  var GH = 'https://github.com/turbogeek/KerMLColoringBook/tree/main/';
  var list = document.getElementById('stops');
  fetch('models/stops.json').then(function (r) { return r.json(); }).then(function (stops) {
    list.innerHTML = '';
    stops.forEach(function (s) {
      var li = document.createElement('li');
      var head = document.createElement('a');
      head.href = GH + s.folder;
      head.className = 'stop-title';
      head.textContent = 'Stop ' + s.stop + ': ' + s.title;
      var files = document.createElement('span');
      files.className = 'files';
      s.files.forEach(function (f, i) {
        var a = document.createElement('a');
        a.href = s.folder + '/' + f;
        a.textContent = f;
        files.appendChild(a);
        if (i < s.files.length - 1) files.appendChild(document.createTextNode(' '));
      });
      li.appendChild(head);
      li.appendChild(files);
      list.appendChild(li);
    });
  }).catch(function () {
    list.innerHTML = '<li>Browse the <a href="' + GH + 'models">models folder on GitHub</a>.</li>';
  });
  fetch('downloads/version.txt').then(function (r) { return r.ok ? r.text() : ''; }).then(function (t) {
    var l = t.trim().split('\n');
    if (l[0]) document.getElementById('version').textContent = 'Version ' + l[0] + (l[1] ? ', ' + l[1] : '') + '.';
  }).catch(function () {});
})();
