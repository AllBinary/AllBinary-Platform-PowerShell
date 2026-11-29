# Generated Code Do Not Modify
# package views.generic.payment

class PaymentView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null

    [void] initFields_PaymentView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_PaymentView()
        return $this
    }
    [object] toXmlNode_1($document) {
        try {
            $paymentNode = $document.createElement_1([PaymentData]::PAYMENT)
            $document.appendChild_1($paymentNode)
            $paymentVector = [PaymentEntityFactory]::getInstance_0().getPaymentEntityInstance_0().get_1($this.getWeblisketSession_0().getUserName_0())
            $size = $paymentVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $payment = $paymentVector.get_1($index)
                $paymentNode.appendChild_1($payment.toXmlNode_1($document))
            }
            return $paymentNode
        } catch {
            $jcaughtN71586 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71586, [Exception])) {
                $e = $jcaughtN71586
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71586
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
            $jcaughtN72296 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72296, [Exception])) {
                $e = $jcaughtN72296
            $error_ = 'Failed to view Payment'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72296
            }
        }
        return $null
    }
}


