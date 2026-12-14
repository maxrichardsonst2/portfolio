// Word counter for the reflection page.
// Visit reflection.html?count to show a live count against the 1,000 word limit.
// It is hidden from normal visitors. Placeholder boxes are not counted.
(function () {
	var box = document.getElementById('reflection-text');
	var bar = document.getElementById('wordbar');
	if (!box || !bar || window.location.search.indexOf('count') === -1) return;
	var clone = box.cloneNode(true);
	[].forEach.call(clone.querySelectorAll('.placeholder, .hint, h3'), function (n) { n.remove(); });
	var words = (clone.textContent.trim().match(/\S+/g) || []).length;
	bar.hidden = false;
	bar.textContent = 'Reflection word count: ' + words + ' / 1000';
	if (words > 1000) bar.className = 'wordbar over';
})();
