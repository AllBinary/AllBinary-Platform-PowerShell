# Generated Code Do Not Modify
# package views.admin.payment.gateways

class SelectNewView : PaymentGatewayViewAbstract {
    [object] $logUtil = $null

    [void] initFields_SelectNewView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_SelectNewView_1($transformInfoInterface_l) {
        $this.jinit_PaymentGatewayViewAbstract_1($transformInfoInterface_l)
        $this.initFields_SelectNewView()
        return $this
    }
    [object] view_0() {
        try {
            $paymentGatewayEntityInterface = [PaymentGatewayEntityFactory]::getInstance_0()
            $existingGateways = $paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1($this.getPaymentGatewayPrimaryKey_0().getStoreName_0())
            $allGatewaysLessExisting = [BasicPaymentTypeUtil]::getInstance_0().difference_1($existingGateways)
            return [PaymentGatewaysView]::new().jinit_PaymentGatewaysView_2($this.getTransformInfoInterface_0(), $allGatewaysLessExisting).view_0()
        } catch {
            $jcaughtN71182 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71182, [Exception])) {
                $e = $jcaughtN71182
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71182
            }
        }
        return $null
    }
}


