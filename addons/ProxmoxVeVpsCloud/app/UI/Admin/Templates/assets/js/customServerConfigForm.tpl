<script>
var mgProxmox_td1;
var mgProxmox_td2;
var mgProxmox_accesshash;
var mgProxmox_selectAdded = false;

function mgProxmox_addSelect() {

    var accessTd = $("#inputServerType").closest("tbody").find(" tr:eq(3)").find(" td:eq(0)");
    mgProxmox_td1 = accessTd.html();
    accessTd.html("Authentication");

    var accessInput = $("#inputServerType").closest("tbody").find(" tr:eq(3)").find(" td:eq(1)");
    mgProxmox_td2 = accessInput.html();
    accessInput.html("<select name=\"accesshash\" class=\"form-control select-inline\"><option value=\"pam\">Linux PAM standard authentication</option><option value=\"pve\">Proxmox VE authentication server</option><option value=\"PVEAPIToken\">API Tokens</option></select>");
    mgProxmox_accesshash ? $("select[name='accesshash']").val(mgProxmox_accesshash) : $("select[name='accesshash']").val("pam")
    mgProxmox_selectAdded = true;

}

function mgProxmox_removeSelect() {
    $("#inputServerType").closest("tbody").find(" tr:eq(3)").find(" td:eq(0)").html(mgProxmox_td1);
    $("#inputServerType").closest("tbody").find(" tr:eq(3)").find(" td:eq(1)").html(mgProxmox_td2);
    mgProxmox_selectAdded = false
}

$(document).ready(function () {

    var pc_ServerType = $("#inputServerType").val();

    mgProxmox_accesshash = $("textarea[name='accesshash']").val();
    if (pc_ServerType == "ProxmoxVeVpsCloud") {
        mgProxmox_addSelect();
    }

    $("#inputServerType").change(function () {
        pc_ServerType = $(this).val();
        console.log(pc_ServerType)

        if (mgProxmox_selectAdded == true && pc_ServerType != "ProxmoxVeVpsCloud") {
            console.log('usun')
            mgProxmox_removeSelect();
        } else if (!mgProxmox_selectAdded && (pc_ServerType == "ProxmoxVeVpsCloud")) {
            console.log('dodaj')
            mgProxmox_addSelect();
        }

    });
});
</script>