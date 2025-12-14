<script>
function mgBytesToSize(bytes) {
    var sizes = ['Bytes', 'KiB', 'MiB', 'GiB', 'TiB'];
    if (bytes <= 1) {
        if (bytes !== 0) {
            var bytes = Number(bytes).toFixed(1);
        }
        return bytes + ' Byte';
    }
    var i = parseInt(Math.floor(Math.log(bytes) / Math.log(1000)));
    return Math.round(bytes / Math.pow(1000, i), 2) + ' ' + sizes[i];
}

function mgTooltipCpu(tooltipItem, data) {
    return Number(tooltipItem.raw).toFixed(2) + "%";
}

function mgTooltipServerLoad(tooltipItem, data) {
    return Number(tooltipItem.raw).toFixed(2);
}

function mgTooltipCallbackForMemory(tooltipItem, data) {
    return mgBytesToSize(tooltipItem.raw);
}

function mgTooltipCallbackForNet(tooltipItem, data) {
    return mgBytesToSize(tooltipItem.raw) + "/s";
}
</script>