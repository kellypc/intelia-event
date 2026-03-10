document.addEventListener("turbo:load", () => {

  const cep = document.querySelector("#registration_cep")
  const phone = document.querySelector("#registration_phone")
  const mobile = document.querySelector("#registration_mobile")

  if (cep) {
    Inputmask("99999-999").mask(cep)
  }

  if (phone) {
    Inputmask("(99) 9999-9999").mask(phone)
  }

  if (mobile) {
    Inputmask("(99) 99999-9999").mask(mobile)
  }

})