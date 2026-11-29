# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot.osgi

class InputAutomationRobotBundleActivator : JObject {
    static [string] $jinterfaces = ' BundleActivator '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $inputRobotInterface = $null
    [object] $serviceFactory = $null

    [void] initFields_InputAutomationRobotBundleActivator() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_InputAutomationRobotBundleActivator_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationRobotBundleActivator()
        $this.init_0()
        return $this
    }
    [void] init_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] registerAsService_1($bundleContext) {
        [OSGIActivatorUtil]::registerAsService_3($bundleContext, $this.getServiceFactory_0(), [InputAutomationRobotServiceInterface].getName_0())
    }
    [object] getInputAutomationRobotChangeListener_1($context) {
        $serviceReference = $context.getServiceReference_1([InputAutomationRobotChangeListener].getName_0())
        if ((-not [JR]::isNull($serviceReference))) {
            $inputAutomationRobotChangeListener = $context.getService_1($serviceReference)
            if (([JR]::isNull($inputAutomationRobotChangeListener))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Service For ServiceReference'))
            }
            return $inputAutomationRobotChangeListener
        } else {
            $this.logUtil.putF_3(('No ServiceReference: ' + [InputAutomationRobotChangeListener].getName_0()), $this, 'getInputAutomationRobotChangeListener')
            return $null
        }
        return $null
    }
    [void] addRobots_1($context) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'addRobots')
            $inputAutomationRobotChangeListener = $this.getInputAutomationRobotChangeListener_1($context)
            if ((-not [JR]::isNull($inputAutomationRobotChangeListener))) {
                $index = 0
                for (; ($index -lt $this.getInputRobotInterface_0().Length); $index++) {
                    $inputAutomationRobotChangeEvent = [InputAutomationRobotUtil]::getChangeEvent_1($this.getInputRobotInterface_0()[$index])
                    $inputAutomationRobotChangeListener.onAdd_1($inputAutomationRobotChangeEvent)
                }
            }
        } catch {
            $jcaughtN69284 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69284, [Exception])) {
                $e = $jcaughtN69284
            $this.logUtil.putF_3($this.commonStrings.EXCEPTION, $this, 'addModules')
            } else {
                throw $jcaughtN69284
            }
        }
    }
    [void] removeRobots_1($context) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'removeRobots')
            $inputAutomationRobotChangeListener = $this.getInputAutomationRobotChangeListener_1($context)
            if ((-not [JR]::isNull($inputAutomationRobotChangeListener))) {
                $index = 0
                for (; ($index -lt $this.getInputRobotInterface_0().Length); $index++) {
                    $inputAutomationRobotChangeEvent = [InputAutomationRobotUtil]::getChangeEvent_1($this.getInputRobotInterface_0()[$index])
                    $inputAutomationRobotChangeListener.onRemove_1($inputAutomationRobotChangeEvent)
                }
            }
        } catch {
            $jcaughtN69736 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69736, [Exception])) {
                $e = $jcaughtN69736
            $this.logUtil.putF_3($this.commonStrings.EXCEPTION, $this, 'removeRobots')
            } else {
                throw $jcaughtN69736
            }
        }
    }
    [void] start_1($context) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.START)
        $this.addRobots_1($context)
        $this.registerAsService_1($context)
    }
    [void] stop_1($context) {
        $this.logUtil.putF_3('Stop', $this, $this.commonStrings.START)
        $this.removeRobots_1($context)
    }
    [object] getServiceFactory_0() {
        return $this.serviceFactory
        return $null
    }
    [void] setServiceFactory_1($serviceObject) {
        $this.serviceFactory = $serviceObject
    }
    [object] getInputRobotInterface_0() {
        return $this.inputRobotInterface
        return $null
    }
    [void] setInputRobotInterface_1($inputRobotInterface_l) {
        $this.inputRobotInterface = $inputRobotInterface_l
    }
}


