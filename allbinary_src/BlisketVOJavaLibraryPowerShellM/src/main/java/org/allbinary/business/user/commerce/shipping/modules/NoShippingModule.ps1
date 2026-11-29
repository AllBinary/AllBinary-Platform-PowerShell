# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules

class NoShippingModule : JObject {
    static [string] $jinterfaces = ' ShippingInterface '
    [object] $commonStrings = $null
    [object] $name = $null
    [object] $description = $null

    [void] initFields_NoShippingModule() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.name = 'No Shipping'
        $this.description = 'This shipping method is for items that are not shipped.'
    }
    [object] jinit_NoShippingModule_0() {
        $this.jinit_JObject_0()
        $this.initFields_NoShippingModule()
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


