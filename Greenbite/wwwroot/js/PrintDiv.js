function PrintDiv(componentSelector, cssName) {
    const baseUrl = window.location.origin;
    var elementToPrint = document.querySelector(componentSelector);
    if (elementToPrint) {
        var params = [
            'height=' + screen.height,
            'width=' + screen.width,
            'fullscreen=yes'
        ].join(',');

        var printWindow = window.open('', '_blank', params);
        printWindow.document.open();
        printWindow.document.write('<html><head><title>Print</title></head><body>');
        printWindow.document.write('<body onload="window.print();window.close()">');
        printWindow.document.write('<link href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700&display=swap" rel="stylesheet" media="all" type="text/css" />');
        printWindow.document.write('<link href="' + baseUrl + '/css/' + cssName + '.css" rel="stylesheet" media="all" type="text/css"/>');
        printWindow.document.write(elementToPrint.innerHTML);
        printWindow.document.write('</body></html>');
        printWindow.document.close();
        printWindow.focus();
    }
}