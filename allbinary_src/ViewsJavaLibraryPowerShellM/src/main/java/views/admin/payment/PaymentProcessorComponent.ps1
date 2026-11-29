# Generated Code Do Not Modify
# package views.admin.payment

class PaymentProcessorComponent : HttpStoreComponentView {
    [object] $logUtil = $null

    [void] initFields_PaymentProcessorComponent() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentProcessorComponent_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_PaymentProcessorComponent()
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $paymentProcessorInterface = [PaymentProcessorInterfaceFactory]::getInstance_0().getInstance_1($this.getTransformInfoInterface_0())
        $paymentProcessorInterface.process_0()
        $httpTransformInfoInterface = $this.getTransformInfoInterface_0()
        $httpTransformInfoInterface.getWeblisketSession_0().removeBasket_0()
        $this.addDomNodeInterface_1($paymentProcessorInterface)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN69974 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69974, [Exception])) {
                $e = $jcaughtN69974
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69974
            }
        }
        return $null
    }
}


