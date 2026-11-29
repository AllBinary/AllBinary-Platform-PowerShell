# Generated Code Do Not Modify
# package org.allbinary.input.automation.module

class InputAutomationModuleFactoryFactory : JObject {
    [object] $logUtil = $null
    [object] $hashMap = $null
    [object] $defaultListModelHelper = $null
    [object] $helpSetListenerInterface = $null

    [void] initFields_InputAutomationModuleFactoryFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InputAutomationModuleFactoryFactory_2($inputAutomationModuleConfigurations, $helpSetListenerInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationModuleFactoryFactory()
        $this.helpSetListenerInterface = $helpSetListenerInterface_l
        $this.defaultListModelHelper = [DefaultListModelHelper]::new().jinit_DefaultListModelHelper_0()
        $this.hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $collection = $inputAutomationModuleConfigurations.getHashMap_0().values_0()
        $iterator = $collection.iterator_0()
        $inputAutomationModuleConfiguration = $null
        while ($iterator.hasNext_0()) {
            $inputAutomationModuleConfiguration = $iterator.next_0()
            $this.add_1($inputAutomationModuleConfiguration)
        }
        $this.defaultListModelHelper.initDefaultModelList_0()
        $this.logUtil.putF_3((((('Loaded ' + [JR]::str($this.hashMap.size_0())) + '/') + [JR]::str($this.defaultListModelHelper.getListModel_0().getSize_0())) + ' Input Automation Modules'), $this, 'Contructor')
        return $this
    }
    [void] add_1($inputAutomationModuleConfiguration) {
        $inputAutomationModuleInterface = $inputAutomationModuleConfiguration.getInputAutomationModuleInterface_0()
        $this.hashMap.put_2($inputAutomationModuleConfiguration.getName_0(), $inputAutomationModuleInterface)
        $this.defaultListModelHelper.add_1($inputAutomationModuleConfiguration.getName_0())
        $helpSet = $inputAutomationModuleInterface.getHelpSet_0()
        if ((-not [JavaHelpSetNotifier]::isNotified_1($helpSet))) {
            $helpSetEvent = [HelpSetEvent]::new().jinit_HelpSetEvent_3($this, $helpSet, [HelpSetEvent]::HELPSET_ADDED)
            $this.helpSetListenerInterface.helpSetAdded_1($helpSetEvent)
        }
    }
    [object] getListModel_0() {
        return $this.defaultListModelHelper.getListModel_0()
        return $null
    }
    [object] getInstance_1($moduleName) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3(('Getting Module: ' + $moduleName), $this, $commonStrings.GET_INSTANCE)
        $inputAutomationModuleFactoryInterface = $this.hashMap.get_1($moduleName)
        if (([JR]::isNull($inputAutomationModuleFactoryInterface))) {
            $this.logUtil.putF_3((('Module: ' + $moduleName) + ' was null'), $this, $commonStrings.GET_INSTANCE)
        }
        return $inputAutomationModuleFactoryInterface
        return $null
    }
}


