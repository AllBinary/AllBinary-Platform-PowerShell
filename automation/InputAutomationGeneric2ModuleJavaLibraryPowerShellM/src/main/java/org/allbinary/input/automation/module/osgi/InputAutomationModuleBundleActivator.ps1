# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi

class InputAutomationModuleBundleActivator : JObject {
    static [string] $jinterfaces = ' BundleActivator '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $inputAutomationModuleInterface = $null
    [object] $serviceFactory = $null

    [void] initFields_InputAutomationModuleBundleActivator() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_InputAutomationModuleBundleActivator_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationModuleBundleActivator()
        $this.init_0()
        return $this
    }
    [void] init_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [object] getInputAutomationConfigurationModuleChangeListener_1($context) {
        $serviceReference = $context.getServiceReference_1([InputAutomationConfigurationModuleChangeListener].getName_0())
        if ((-not [JR]::isNull($serviceReference))) {
            $inputAutomationConfigurationModuleChangeListener = $context.getService_1($serviceReference)
            if (([JR]::isNull($inputAutomationConfigurationModuleChangeListener))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Service For ServiceReference'))
            }
            return $inputAutomationConfigurationModuleChangeListener
        } else {
            $this.logUtil.putF_3(('No ServiceReference: ' + [InputAutomationConfigurationModuleChangeListener].getName_0()), $this, 'addModules')
            return $null
        }
        return $null
    }
    [void] addModules_1($context) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'addModules')
            $inputAutomationConfigurationModuleChangeListener = $this.getInputAutomationConfigurationModuleChangeListener_1($context)
            if ((-not [JR]::isNull($inputAutomationConfigurationModuleChangeListener))) {
                $index = 0
                for (; ($index -lt $this.getInputAutomationModuleInterface_0().Length); $index++) {
                    $inputAutomationConfigurationModuleChangeEvent = [InputAutomationConfigurationUtil]::getChangeEvent_1($this.getInputAutomationModuleInterface_0()[$index])
                    $inputAutomationConfigurationModuleChangeListener.onAdd_1($inputAutomationConfigurationModuleChangeEvent)
                }
            }
        } catch {
            $jcaughtN68788 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68788, [Exception])) {
                $e = $jcaughtN68788
            $this.logUtil.putF_3($this.commonStrings.EXCEPTION, $this, 'addModules')
            } else {
                throw $jcaughtN68788
            }
        }
    }
    [void] registerAsService_1($bundleContext) {
        [OSGIActivatorUtil]::registerAsService_3($bundleContext, $this.getServiceFactory_0(), [InputAutomationModuleServiceInterface].getName_0())
    }
    [void] removeModules_1($context) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'removeModules')
            $inputAutomationConfigurationModuleChangeListener = $this.getInputAutomationConfigurationModuleChangeListener_1($context)
            if ((-not [JR]::isNull($inputAutomationConfigurationModuleChangeListener))) {
                $index = 0
                for (; ($index -lt $this.getInputAutomationModuleInterface_0().Length); $index++) {
                    $inputAutomationConfigurationModuleChangeEvent = [InputAutomationConfigurationUtil]::getChangeEvent_1($this.getInputAutomationModuleInterface_0()[$index])
                    $inputAutomationConfigurationModuleChangeListener.onRemove_1($inputAutomationConfigurationModuleChangeEvent)
                }
            }
        } catch {
            $jcaughtN69355 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69355, [Exception])) {
                $e = $jcaughtN69355
            $this.logUtil.putF_3($this.commonStrings.EXCEPTION, $this, 'removeModules')
            } else {
                throw $jcaughtN69355
            }
        }
    }
    [void] start_1($context) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.START)
        $this.addModules_1($context)
        $this.registerAsService_1($context)
    }
    [void] stop_1($context) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'stop')
        $this.removeModules_1($context)
    }
    [object] getInputAutomationModuleInterface_0() {
        return $this.inputAutomationModuleInterface
        return $null
    }
    [void] setInputAutomationModuleInterface_1($inputAutomationModuleInterface_l) {
        $this.inputAutomationModuleInterface = $inputAutomationModuleInterface_l
    }
    [object] getServiceFactory_0() {
        return $this.serviceFactory
        return $null
    }
    [void] setServiceFactory_1($serviceObject) {
        $this.serviceFactory = $serviceObject
    }
}


