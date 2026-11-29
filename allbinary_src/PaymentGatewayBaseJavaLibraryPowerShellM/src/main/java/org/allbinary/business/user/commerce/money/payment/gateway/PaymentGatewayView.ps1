# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway

class PaymentGatewayView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $paymentGatewayInterface = $null

    [void] initFields_PaymentGatewayView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_PaymentGatewayView_1($paymentGatewayInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_PaymentGatewayView()
        $this.paymentGatewayInterface = $paymentGatewayInterface_l
        return $this
    }
    [object] getPaymentGatewayInterface_0() {
        return $this.paymentGatewayInterface
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, 'toXmlNode')
            }
            $hashMap = [PaymentGatewayMapping]::new().jinit_PaymentGatewayMapping_1($this.paymentGatewayInterface).toHashMap_0()
            $hashMap.putAll_1($this.toHashMap_0())
            $paymentGatewayNode = [ModDomHelper]::createNodeWithValueNodes_3($document, [PaymentGatewayData]::NAME.toString_0(), $hashMap)
            return $paymentGatewayNode
        } catch {
            $jcaughtN70864 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70864, [Exception])) {
                $e = $jcaughtN70864
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70864
            }
        }
        return $null
    }
}


