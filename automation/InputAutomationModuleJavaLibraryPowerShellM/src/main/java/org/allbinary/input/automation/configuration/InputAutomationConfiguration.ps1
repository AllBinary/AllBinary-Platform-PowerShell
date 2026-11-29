# Generated Code Do Not Modify
# package org.allbinary.input.automation.configuration

class InputAutomationConfiguration : JObject {
    [object] $logUtil = $null
    [object] $installed = $false
    [object] $inputAutomationModuleConfigurationList = $null
    static [object] $FILENAME = 'InputAutomationConfig.xml'

    [void] initFields_InputAutomationConfiguration() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InputAutomationConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationConfiguration()
        return $this
    }
    static [object] getFile_0() {
        return [File]::new().jinit_File_1([InputAutomationConfiguration]::FILENAME)
        return $null
    }
    [object] isInstalled_0() {
        return $this.installed
        return $null
    }
    [void] setInstalled_1($installed_l) {
        $this.installed = $installed_l
        $this.logUtil.putF_3(('Installed: ' + [JR]::str($installed_l)), $this, 'setIntalled')
    }
    [object] getInputAutomationModuleConfigurationList_0() {
        return $this.inputAutomationModuleConfigurationList
        return $null
    }
    [void] save_0() {
        $document = [DomDocumentHelper]::create_0()
        $file = [File]::new().jinit_File_1([InputAutomationConfiguration]::FILENAME)
        [FileUtil]::getInstance_0().copy_2([AbPath]::new().jinit_AbPath_2($file.getAbsolutePath_0(), [StringUtil]::getInstance_0().EMPTY_STRING), [AbPath]::new().jinit_AbPath_2(($file.getAbsolutePath_0() + '.bak.xml'), [StringUtil]::getInstance_0().EMPTY_STRING))
        $jaxbContext = [JAXBContext]::newInstance_1([InputAutomationConfiguration])
        $marshaller = $jaxbContext.createMarshaller_0()
        $marshaller.setProperty_2([Marshaller]::JAXB_FORMATTED_OUTPUT, $true)
        $marshaller.marshal_2($this, $document)
        [DomDocumentFileHelper]::save_2([FileWrapperUtil]::wrapFile_1($file), $document)
    }
}


