// Example starter JavaScript for disabling form submissions if there are invalid fields
(() => {
  'use strict'

  // Fetch all the forms we want to apply custom Bootstrap validation styles to
  const forms = document.querySelectorAll('.needs-validation')

  // Loop over them and prevent submission
  Array.from(forms).forEach(form => {
    form.addEventListener('submit', event => {
      if (!form.checkValidity()) {
        event.preventDefault()
        event.stopPropagation()
      }

      form.classList.add('was-validated')
    }, false)
  })
})()

//<!-- start script** This script only for form in alpha or number validation -->

const alphaRegex = /^[A-Za-z\s]*$/;
const numberRegex = /^[0-9]{0,10}$/;

function checkAlpha(event) // event is an object
{
    let data = event.target.value

    if (!alphaRegex.test(data)) // this is return me false but false opposite true because ! this expression
    {
        event.target.value = data.replace(/[^a-zA-Z ]/g, '');

        Swal.fire({
            title: "Format Error",
            text: "Only Alphabets",
            icon: "error"
        });
    }
}

function checkDigit(event) {
    let data = event.target.value

    if (!numberRegex.test(data)) {
        event.target.value = data.replace(/[^0-9]/g, '')

        Swal.fire({
            title: "Format Error",
            text: "Only Digits",
            icon: "error"
        });
    }
}

