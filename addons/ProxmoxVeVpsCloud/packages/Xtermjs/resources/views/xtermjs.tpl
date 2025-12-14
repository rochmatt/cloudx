<!doctype html>
<html>
<head>
    {literal}
    <link rel="stylesheet" href="{/literal}{$cssUrl}{literal}/terminal-fullscreen.css" />
    <link rel="stylesheet" href="{/literal}{$xtermAssets}{literal}/css/xterm.css" />
    <script src="{/literal}{$xtermAssets}{literal}/js/xterm.js"></script>
    <script src="{/literal}{$xtermAssets}{literal}/js/addon-attach.js"></script>
    <script src="{/literal}{$xtermAssets}{literal}/js/addon-fit.js"></script>
    {/literal}
</head>
<body>
<div id="terminal"></div>
{literal}
<script>
    const term = new Terminal();
    const fitAddon = new FitAddon.FitAddon();
    term.loadAddon(fitAddon);
    term.open(document.getElementById('terminal'));
    fitAddon.fit();

    const socket = new WebSocket("{/literal}{$websocketUrl}{literal}");
    socket.onopen = () => {
        const attachAddon = new AttachAddon.AttachAddon(socket);
        term.loadAddon(attachAddon);

         const initCommands = {/literal}{$initCommands}{literal};
        initCommands.forEach(data => socket.send(atob(data) + '\n'));
    };

    {/literal}{if $keepAliveInterval gt 0}{literal}
    keepAlive = setInterval(function () {
        socket.send("{/literal}{$keepAliveMessage}{literal}");
    }, {/literal}{$keepAliveInterval}{literal});
    {/literal}{/if}{literal}

    {/literal}{if $escapeUserCommand}{literal}
    term.onData(function (data) {
        socket.send("0:" + unescape(encodeURIComponent(data)).length.toString() + ":" +  data)
    });
    {/literal}
    {/if}{literal}

    window.addEventListener('resize', () => fitAddon.fit());
</script>
{/literal}
</body>
</html>