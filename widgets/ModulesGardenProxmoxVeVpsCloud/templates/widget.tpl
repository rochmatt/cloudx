<script type="text/javascript">
    function MGProxmoxVeVpsCloudWidget() {
        $("#MGProxmoxVeVpsCloudWidget").html("<p style=\"text-align: center\"><img src=\"images/loading.gif\"/></p>");
        $.post(document.location.toString(), "GetMGProxmoxVeVpsCloudWidgetContent=1&ajax=1", function (data) {
            var MGLoadWidget = new Promise(function(resolve, reject) {
                $("#MGProxmoxVeVpsCloudWidget").html(data);
                resolve(1);
            });
        });
    }
    $(function () {
        MGProxmoxVeVpsCloudWidget();
    });
</script>
<style>
    #MGProxmoxVeVpsCloudWidget{
        height: 300px;
    }
</style>
<div id="MGProxmoxVeVpsCloudWidget" class="widget-content-padded"></div>
