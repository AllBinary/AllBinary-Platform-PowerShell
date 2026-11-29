# Generated Code Do Not Modify
# package views.admin.payment.gateway

class GatewayView : PaymentGatewayViewAbstract {
    [object] $logUtil = $null

    [void] initFields_GatewayView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GatewayView_1($transformInfoInterface_l) {
        $this.jinit_PaymentGatewayViewAbstract_1($transformInfoInterface_l)
        $this.initFields_GatewayView()
        return $this
    }
    [void] getFormData_1($request) {
        ([PaymentGatewayViewAbstract]$this).getFormData_1($request)
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($this.getPaymentGatewayPrimaryKey_0().getName_0())) {
            $this.getPaymentGatewayPrimaryKey_0().setName_1($this.getWeblisketSession_0().getPaymentMethod_0())
        }
    }
    [object] view_0() {
        try {
            $paymentGatewayInterface = [PaymentGatewayEntityFactory]::getInstance_0().getPaymentGatewayInterface_2($this.getPaymentGatewayPrimaryKey_0().getStoreName_0(), [BasicPaymentTypeUtil]::getInstance_0().get_1($this.getPaymentGatewayPrimaryKey_0().getName_0()))
            return [PaymentGatewayComponent]::new().jinit_PaymentGatewayComponent_2($this.getTransformInfoInterface_0(), $paymentGatewayInterface).view_0()
        } catch {
            $jcaughtN71462 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71462, [Exception])) {
                $e = $jcaughtN71462
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'edit()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71462
            }
        }
        return $null
    }
}


