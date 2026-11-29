# Generated Code Do Not Modify
# package views.admin.payment.gateway

class PaymentGatewayViewAbstract : TransformInfoHttpComposite {
    [object] $paymentGatewayPrimaryKey = $null

    [void] initFields_PaymentGatewayViewAbstract() {
    }
    [object] jinit_PaymentGatewayViewAbstract_1($transformInfoInterface_l) {
        $this.jinit_TransformInfoHttpComposite_1($transformInfoInterface_l)
        $this.initFields_PaymentGatewayViewAbstract()
        $this.getFormData_1($this.getPageContext_0().getRequest_0())
        return $this
    }
    [void] getFormData_1($request) {
        $storeName = $this.getWeblisketSession_0().getStoreName_0()
        $gatewayName = $request.getParameter_1([PaymentGatewayData]::NAME.toString_0())
        $this.setPaymentGatewayPrimaryKey_1([PaymentGatewayPrimaryKey]::new().jinit_PaymentGatewayPrimaryKey_2($storeName, $gatewayName))
    }
    [object] getPaymentGatewayPrimaryKey_0() {
        return $this.paymentGatewayPrimaryKey
        return $null
    }
    [void] setPaymentGatewayPrimaryKey_1($paymentGatewayPrimaryKey_l) {
        $this.paymentGatewayPrimaryKey = $paymentGatewayPrimaryKey_l
    }
}


