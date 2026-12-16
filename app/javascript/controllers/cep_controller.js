import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["cep", "address", "city", "state", "status", "button"]

  async search() {
    const cep = this.cepTarget.value.replace(/\D/g, "")

    if (cep.length !== 8) {
      this.statusTarget.textContent = "Informe um CEP com 8 dígitos."
      return
    }

    this.buttonTarget.disabled = true
    this.statusTarget.textContent = "Consultando..."

    try {
      const response = await fetch(`https://viacep.com.br/ws/${cep}/json/`)
      if (!response.ok) throw new Error("Erro na requisição")

      const data = await response.json()
      if (data.erro) {
        this.statusTarget.textContent = "CEP não encontrado."
        return
      }

      if (data.logradouro) this.addressTarget.value = data.logradouro
      if (data.localidade) this.cityTarget.value = data.localidade
      if (data.uf) this.stateTarget.value = data.uf
      this.statusTarget.textContent = "Endereço preenchido."
    } catch (_error) {
      this.statusTarget.textContent = "Erro ao consultar o CEP."
    } finally {
      this.buttonTarget.disabled = false
    }
  }
}