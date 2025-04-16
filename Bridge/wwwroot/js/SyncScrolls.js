window.SyncScrolls = function (nameColId, gridId, timelineId) {
    let nameCol = document.getElementById(nameColId);
    let grid = document.getElementById(gridId);
    let timeline = document.getElementById(timelineId);

    var success = nameCol != null && grid != null;
    if (success) {
        function nameScrollHandler() {
            nameCol = document.getElementById(nameColId);
            grid = document.getElementById(gridId);
            if (nameCol != null && grid != null) {
                grid.scrollTop = nameCol.scrollTop;
            }
        }

        function gridScrollHandler() {
            nameCol = document.getElementById(nameColId);
            grid = document.getElementById(gridId);
            timeline = document.getElementById(timelineId);

            if (nameCol != null && grid != null) {
                nameCol.scrollTop = grid.scrollTop;
            }
            if (grid != null && timeline != null) {
                timeline.scrollLeft = grid.scrollLeft;
            }
        }

        nameCol.addEventListener('scroll', nameScrollHandler);
        grid.addEventListener('scroll', gridScrollHandler);

        window._scrollSyncCleanup = function () {
            nameCol.removeEventListener('scroll', nameScrollHandler);
            grid.removeEventListener('scroll', gridScrollHandler);
        };

        return true;
    }

    return false;
}

window.RemoveSyncScrolls = function () {
    if (window._scrollSyncCleanup) {
        window._scrollSyncCleanup();
        window._scrollSyncCleanup = null;
        console.log("bye");
    }
}