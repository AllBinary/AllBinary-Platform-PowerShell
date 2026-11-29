# Generated Code Do Not Modify
# package bundle.input.automation

class InputAutomationBundleActivator : JObject {
    static [string] $jinterfaces = ' BundleActivator InputAutomationBundleActivatorListenerInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    static [object] $moduleManagementThread = $null
    static [object] $bundleContext = $null

    [void] initFields_InputAutomationBundleActivator() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_InputAutomationBundleActivator_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationBundleActivator()
        return $this
    }
    static [object] getBundleContext_0() {
        return [InputAutomationBundleActivator]::bundleContext
        return $null
    }
    [void] start_1($bundleContext_l) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.START)
            [InputAutomationBundleActivator]::bundleContext = $bundleContext_l
            [InputAutomationBundleActivator]::moduleManagementThread = [Thread]::new().jinit_Thread_1([InputAutomationNewBundleRunnable]::new().jinit_InputAutomationNewBundleRunnable_1($this))
            [InputAutomationBundleActivator]::moduleManagementThread.start_0()
            [InputAutomationJFrame]::create_1($this)
        } catch {
            $jcaughtN70732 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70732, [Exception])) {
                $e = $jcaughtN70732
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.START, $e)
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70732
            }
        }
    }
    [void] registerAsService_0() {
        [OSGIActivatorUtil]::registerAsService_3($this.getBundleContext_0(), [InputAutomationServiceFactory]::getInstance_0(), [InputAutomationConfigurationModuleChangeListener].getName_0())
        [OSGIActivatorUtil]::registerAsService_3($this.getBundleContext_0(), [InputAutomationServiceFactory]::getInstance_0(), [InputAutomationRobotChangeListener].getName_0())
    }
    [void] useServices_0() {
        [InputAutomationRobotServiceConsumer]::new().jinit_InputAutomationRobotServiceConsumer_1($this.getBundleContext_0()).process_0()
        [InputAutomationModuleServiceConsumer]::new().jinit_InputAutomationModuleServiceConsumer_1($this.getBundleContext_0()).process_0()
    }
    [void] stop_1($context) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'stop')
        if ((-not [JR]::isNull([InputAutomationJFrame]::getInstance_0()))) {
            [InputAutomationJFrame]::destroy_0()
        } else {
            $this.logUtil.putF_3('Nothing to stop', $this, 'stop')
        }
    }
}


