# Generated Code Do Not Modify
# package admin.taghelpers

class PaymentProcessHelper : TagHelper {
    [object] $paymentProcessorComponent = $null

    [void] initFields_PaymentProcessHelper() {
    }
    [object] jinit_PaymentProcessHelper_2($propertiesHashMap, $pageContext) {
        $this.jinit_TagHelper_0()
        $this.initFields_PaymentProcessHelper()
        $transformInfoInterface = [TransformInfoHttpFactory]::getInstance_2($propertiesHashMap, $pageContext)
        $this.paymentProcessorComponent = [PaymentProcessorComponent]::new().jinit_PaymentProcessorComponent_1($transformInfoInterface)
        return $this
    }
    [object] process_0() {
        return $this.paymentProcessorComponent.view_0()
        return $null
    }
}


