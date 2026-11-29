# Generated Code Do Not Modify
# package views.admin.payment.gateways

class PaymentGatewaysView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $paymentGatewayVector = $null

    [void] initFields_PaymentGatewaysView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentGatewaysView_2($transformInfoInterface_l, $gatewayVector) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_PaymentGatewaysView()
        $this.paymentGatewayVector = $gatewayVector
        return $this
    }
    [object] toXmlNode_1($document) {
        try {
            $storeName = $this.getTransformInfoInterface_0().getStoreName_0()
            $paymentGatewaysNode = $document.createElement_1([PaymentGatewaysData]::NAME)
            $size = $this.paymentGatewayVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $paymentType = $this.paymentGatewayVector.get_1($index)
                $hashMap = $paymentType.toHashMap_0()
                $hashMap.put_2([EntryData]::getInstance_0().DEFAULT, [PaymentTypeUtil]::getInstance_0().getDefault_1($storeName).getBasicPaymentType_0().getName_0())
                $paymentGatewayNode = [ModDomHelper]::createNodeWithValueNodes_3($document, [PaymentGatewayData]::NAME.toString_0(), $hashMap)
                $paymentGatewaysNode.appendChild_1($paymentGatewayNode)
            }
            return $paymentGatewaysNode
        } catch {
            $jcaughtN71161 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71161, [Exception])) {
                $e = $jcaughtN71161
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71161
            }
        }
        return $null
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN72023 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72023, [Exception])) {
                $e = $jcaughtN72023
            $error_ = 'Failed to view payment gateways'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72023
            }
        }
        return $null
    }
}


