output "vm_public_ip" {
  value = azurerm_linux_virtual_machine.vm.public_ip_address
}

output "vm_name" {
  value = azurerm_linux_virtual_machine.vm.name
}

output "image_reference" {
  value = "${azurerm_linux_virtual_machine.vm.source_image_reference[0].publisher}:${azurerm_linux_virtual_machine.vm.source_image_reference[0].offer}:${azurerm_linux_virtual_machine.vm.source_image_reference[0].sku}"
}

output "website_url" {
  value = "http://${azurerm_linux_virtual_machine.vm.public_ip_address}:${var.web_port}"
}