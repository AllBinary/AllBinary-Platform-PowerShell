# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules

class UspsShippingModule : JObject {
    static [string] $jinterfaces = ' ShippingInterface '
    [object] $name = $null
    [object] $description = $null

    [void] initFields_UspsShippingModule() {
        $this.name = 'USPS'
        $this.description = 'Snail Mail'
    }
    [object] jinit_UspsShippingModule_0() {
        $this.jinit_JObject_0()
        $this.initFields_UspsShippingModule()
        return $this
    }
    [object] getCost_1($order) {
        return [Money]::new().jinit_Money_0()
        return $null
    }
    [object] getDescription_0() {
        return $this.description
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
}


