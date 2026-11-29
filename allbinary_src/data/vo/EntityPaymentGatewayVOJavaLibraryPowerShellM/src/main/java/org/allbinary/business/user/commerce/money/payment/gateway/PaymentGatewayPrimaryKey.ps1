# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway

class PaymentGatewayPrimaryKey : JObject {
    static [string] $jinterfaces = ' Serializable '
    [object] $storeName = $null
    [object] $name = $null

    [void] initFields_PaymentGatewayPrimaryKey() {
    }
    [object] jinit_PaymentGatewayPrimaryKey_2($storeName_l, $gatewayName) {
        $this.jinit_JObject_0()
        $this.initFields_PaymentGatewayPrimaryKey()
        $this.setStoreName_1($storeName_l)
        $this.setName_1($gatewayName)
        return $this
    }
    [object] getStoreName_0() {
        return $this.storeName
        return $null
    }
    [void] setStoreName_1($storeName_l) {
        $this.storeName = $storeName_l
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([PaymentGatewayPrimaryKey].getName_0())
        $stringBuffer.append_1([StoreFront].getName_0())
        $stringBuffer.append_1(' =')
        $stringBuffer.append_1($this.getStoreName_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1([PaymentGateway].getName_0())
        $stringBuffer.append_1('=')
        $stringBuffer.append_1($this.getName_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


