# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic

class InputAutomationGenericModuleServiceFactory : InputAutomationModuleServiceFactory {
    [object] $logUtil = $null
    static [object] $inputAutomationGenericModuleServiceFactory = $null

    static InputAutomationGenericModuleServiceFactory() {
        [InputAutomationGenericModuleServiceFactory]::inputAutomationGenericModuleServiceFactory = [InputAutomationGenericModuleServiceFactory]::new().jinit_InputAutomationGenericModuleServiceFactory_0()
    }

    [void] initFields_InputAutomationGenericModuleServiceFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InputAutomationGenericModuleServiceFactory_0() {
        $this.jinit_InputAutomationModuleServiceFactory_0()
        $this.initFields_InputAutomationGenericModuleServiceFactory()
        try {
            $inputAutomationModuleInterfaceArray_l = [object[]]::new(1)
            $inputAutomationModuleInterfaceArray_l[0] = [GenericModuleFactory]::new().jinit_GenericModuleFactory_0()
            $this.setInputAutomationModuleInterfaceArray_1($inputAutomationModuleInterfaceArray_l)
        } catch {
            $jcaughtN67648 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67648, [Exception])) {
                $e = $jcaughtN67648
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN67648
            }
        }
        return $this
    }
    static [object] getInstance_0() {
        return [InputAutomationGenericModuleServiceFactory]::inputAutomationGenericModuleServiceFactory
        return $null
    }
}


