# Generated Code Do Not Modify
# package org.allbinary.input.automation.osgi

class InputAutomationServiceFactory : JObject {
    static [string] $jinterfaces = ' ServiceFactory '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    static [object] $inputAutomationServiceFactory = $null

    static InputAutomationServiceFactory() {
        [InputAutomationServiceFactory]::inputAutomationServiceFactory = [InputAutomationServiceFactory]::new().jinit_InputAutomationServiceFactory_0()
    }

    [void] initFields_InputAutomationServiceFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_InputAutomationServiceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationServiceFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [InputAutomationServiceFactory]::inputAutomationServiceFactory
        return $null
    }
    [object] getService_2($bundle, $registration) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'getService')
        return [InputAutomationJFrame]::getInstance_0()
        return $null
    }
    [void] ungetService_3($bundle, $registration, $service) {
    }
}


