# Generated Code Do Not Modify
# package views.admin.payment.gateways

class SelectExistingView : PaymentGatewayViewAbstract {
    [object] $logUtil = $null

    [void] initFields_SelectExistingView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_SelectExistingView_1($transformInfoInterface_l) {
        $this.jinit_PaymentGatewayViewAbstract_1($transformInfoInterface_l)
        $this.initFields_SelectExistingView()
        return $this
    }
    [object] view_0() {
        try {
            $paymentGatewayEntityInterface = [PaymentGatewayEntityFactory]::getInstance_0()
            $existingGateways = $paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1($this.getPaymentGatewayPrimaryKey_0().getStoreName_0())
            return [PaymentGatewaysView]::new().jinit_PaymentGatewaysView_2($this.getTransformInfoInterface_0(), $existingGateways).view_0()
        } catch {
            $jcaughtN70982 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70982, [Exception])) {
                $e = $jcaughtN70982
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70982
            }
        }
        return $null
    }
}


