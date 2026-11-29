# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules

class BasicWeightShippingModule : JObject {
    static [string] $jinterfaces = ' ShippingInterface '
    [object] $commonStrings = $null
    [object] $name = $null
    [object] $description = $null

    [void] initFields_BasicWeightShippingModule() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.name = 'Basic Shipping (5 to 7 working days)'
        $this.description = 'We will soon provide a variety of shipping methods.'
    }
    [object] jinit_BasicWeightShippingModule_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicWeightShippingModule()
        return $this
    }
    [object] getCost_1($order) {
        $basket = $order.getBasket_0()
        $money = [Money]::new().jinit_Money_0()
        $money.add_1($basket.getTotalWeight_0())
        $money.multiply_1(1)
        $money.add_1('3.50')
        return $money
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


