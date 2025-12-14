<script>
$(document).on("click", ".virtualizationChangeConfirmButton", function (event) {
    event.preventDefault();
    $("form[name=packagefrm]").submit();
});

$(document).on("click", ".productTypeChangeConfirmButton", function (event) {
    event.preventDefault();
    $("form[name=packagefrm]").submit();
});

$(document).on("change", "select[name='customconfigoption[defaultNode]']", function (event) {
    $("form[name=packagefrm]").submit();
});
</script>