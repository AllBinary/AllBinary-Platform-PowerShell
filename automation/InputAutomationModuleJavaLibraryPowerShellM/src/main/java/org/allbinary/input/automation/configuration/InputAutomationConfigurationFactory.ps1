# Generated Code Do Not Modify
# package org.allbinary.input.automation.configuration

class InputAutomationConfigurationFactory : JObject {
    [object] $logUtil = $null
    [object] $inputAutomationConfiguration = $null
    static [object] $instance = $null

    static InputAutomationConfigurationFactory() {
        [InputAutomationConfigurationFactory]::instance = [InputAutomationConfigurationFactory]::new().jinit_InputAutomationConfigurationFactory_0()
    }

    [void] initFields_InputAutomationConfigurationFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.inputAutomationConfiguration = $null
    }
    static [object] getInstance_0() {
        return [InputAutomationConfigurationFactory]::instance
        return $null
    }
    [object] jinit_InputAutomationConfigurationFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationConfigurationFactory()
        return $this
    }
    [void] init_1($abeClientInformation) {
        $logUtil_l = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $INPUT_AUTOMATION_CONFIGURATION = 'InputAutomationConfiguration'
        $file = [InputAutomationConfiguration]::getFile_0()
        if ($file.isFile_0()) {
            $logUtil_l.putF_3('LoadingConfiguration', $INPUT_AUTOMATION_CONFIGURATION, $commonStrings.INIT)
            $jaxbContext = [JAXBContext]::newInstance_1([InputAutomationConfiguration])
            $unmarshaller = $jaxbContext.createUnmarshaller_0()
            $root = $unmarshaller.unmarshal_2([StreamSource]::new().jinit_StreamSource_1([FileInputStream]::new().jinit_FileInputStream_1($file)), [InputAutomationConfiguration])
            $this.inputAutomationConfiguration = $root.getValue_0()
            $inputAutomationModuleConfigurationList = $this.inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0()
            $logUtil_l.putF_3(((('isInstalled: ' + [JR]::str($this.inputAutomationConfiguration.isInstalled_0())) + ' inputAutomationModuleConfigurationList: ') + [JR]::str($inputAutomationModuleConfigurationList)), $INPUT_AUTOMATION_CONFIGURATION, $commonStrings.INIT)
            if ((-not [JR]::isNull($inputAutomationModuleConfigurationList))) {
                $size = $inputAutomationModuleConfigurationList.size_0()
                $inputAutomationModuleConfiguration = $null
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $inputAutomationModuleConfiguration = $inputAutomationModuleConfigurationList.get_1($index)
                    $inputAutomationModuleConfiguration.init_1($abeClientInformation)
                }
            }
            $logUtil_l.putF_3('LoadedConfiguration', $INPUT_AUTOMATION_CONFIGURATION, $commonStrings.INIT)
        } else {
            $logUtil_l.putF_3('New Configuration', $INPUT_AUTOMATION_CONFIGURATION, $commonStrings.INIT)
            $this.inputAutomationConfiguration = [InputAutomationConfiguration]::new().jinit_InputAutomationConfiguration_0()
        }
    }
}


