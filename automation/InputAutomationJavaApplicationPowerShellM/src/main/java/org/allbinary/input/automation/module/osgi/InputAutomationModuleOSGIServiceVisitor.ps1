# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi

class InputAutomationModuleOSGIServiceVisitor : JObject {
    static [string] $jinterfaces = ' OSGIServiceVisitorInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null

    [void] initFields_InputAutomationModuleOSGIServiceVisitor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_InputAutomationModuleOSGIServiceVisitor_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationModuleOSGIServiceVisitor()
        return $this
    }
    [object] visit_1([object]$anyType) {
        return $this.visit_1($anyType)
        return $null
    }
    [object] visit_1([object]$osgiServiceInterface) {
        try {
            $inputAutomationModuleService = $osgiServiceInterface
            $inputAutomationModuleInterfaceArray = $inputAutomationModuleService.getInputAutomationModuleInterfaceArray_0()
            $index = 0
            for (; ($index -lt $inputAutomationModuleInterfaceArray.Length); $index++) {
                [InputAutomationJFrame]::getInstance_0().onAdd_1([InputAutomationConfigurationUtil]::getChangeEvent_1($inputAutomationModuleInterfaceArray[$index]))
            }
            return $true
        } catch {
            $jcaughtN68711 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68711, [Exception])) {
                $e = $jcaughtN68711
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'visit', $e)
            return $false
            } else {
                throw $jcaughtN68711
            }
        }
        return $null
    }
}


