console.log("Masks carregada")

document.addEventListener("turbo:load", function () {

  console.log("JS carregado")

  const cepField = document.getElementById("registration_cep")

  if (!cepField) {
    console.log("CEP não encontrado")
    return
  }

  console.log("CEP encontrado")

  cepField.addEventListener("blur", function () {

    console.log("Evento blur disparou")

    const cep = cepField.value.replace(/\D/g, "")

    console.log("CEP digitado:", cep)

    if (cep.length !== 8) return

    fetch(`https://viacep.com.br/ws/${cep}/json/`)
      .then(response => response.json())
      .then(data => {

        console.log("Resposta ViaCEP:", data)

        if (data.erro) return

        document.getElementById("registration_street").value = data.logradouro
        document.getElementById("registration_city").value = data.localidade
        document.getElementById("registration_state").value = data.uf

        if (window.M) {
          M.updateTextFields()
        }

      })

  })

})