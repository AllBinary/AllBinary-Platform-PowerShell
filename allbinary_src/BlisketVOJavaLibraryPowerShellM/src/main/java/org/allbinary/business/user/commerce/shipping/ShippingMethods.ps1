# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping

class ShippingMethods : JObject {
    static [string] $jinterfaces = ' ShippingMethodsInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $shippingVector = $null
    [object] $defaultShippingMethodInterface = $null

    [void] initFields_ShippingMethods() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_ShippingMethods_2($abeClientInformation, $storeFrontInterface) {
        $this.jinit_JObject_0()
        $this.initFields_ShippingMethods()
        $this.defaultShippingMethodInterface = [ShippingMethodsFactory]::new().jinit_ShippingMethodsFactory_2($abeClientInformation, $storeFrontInterface).getDefaultInstance_0()
        $this.shippingVector = [ShippingMethodsFactory]::new().jinit_ShippingMethodsFactory_2($abeClientInformation, $storeFrontInterface).getInstance_0()
        return $this
    }
    [object] get_0() {
        return $this.shippingVector
        return $null
    }
    [object] getShippingInterface_1($name) {
        $shipping = $null
        $size = $this.shippingVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $shipping = $this.shippingVector.get_1($index)
            if (($name.compareTo_1($shipping.getName_0()) -eq 0)) {
                return $shipping
            }
        }
        $error_ = ('Error Finding Shipping: ' + $name)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SHIPPINGERROR)) {
            $this.logUtil.putF_3($this.commonStrings.EXCEPTION, $this, 'getShippingInterface(String name)')
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($error_))
        return $null
    }
    [object] getDefault_0() {
        return $this.defaultShippingMethodInterface
        return $null
    }
}


