# Generated Code Do Not Modify
# package views.admin.payment.gateway

class PaymentGatewayComponent : HttpStoreComponentView {
    [object] $logUtil = $null
    [object] $paymentGatewayInterface = $null

    [void] initFields_PaymentGatewayComponent() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentGatewayComponent_2($transformInfoInterface_l, $paymentGatewayInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_PaymentGatewayComponent()
        $this.paymentGatewayInterface = $paymentGatewayInterface_l
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $paymentType = [BasicPaymentTypeUtil]::getInstance_0().get_1($this.paymentGatewayInterface.getName_0())
        $paymentGatewayDomNodeFactoryInterface = $paymentType.getPaymentGatewayDomNodeFactoryInterface_0()
        $domNodeInterface = $paymentGatewayDomNodeFactoryInterface.getInstance_1($this.paymentGatewayInterface)
        $this.addDomNodeInterface_1($domNodeInterface)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN70673 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70673, [Exception])) {
                $e = $jcaughtN70673
            $error_ = 'Failed to view payment gateway'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70673
            }
        }
        return $null
    }
}


