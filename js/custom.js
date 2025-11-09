$(function () {
    $("input[ID*='Date']").datepicker({ dateFormat: "dd/mm/yy", changeMonth: true, changeYear: true, yearRange: "-100:+0" })


//Change width of form control span for checkboxes
    $("input[type='checkbox']").parent().attr('style', 'width:40px');

});