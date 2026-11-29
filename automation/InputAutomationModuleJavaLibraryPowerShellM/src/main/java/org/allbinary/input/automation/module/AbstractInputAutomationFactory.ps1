# Generated Code Do Not Modify
# package org.allbinary.input.automation.module

class AbstractInputAutomationFactory : InputAutomationModuleFactoryInterface {
    [object] $name = $null
    [object] $jPanel = $null
    [object] $helpSet = $null

    [void] initFields_AbstractInputAutomationFactory() {
    }
    [object] jinit_AbstractInputAutomationFactory_3($name_l, $jPanel_l, $helpSet_l) {
        $this.jinit_InputAutomationModuleFactoryInterface_0()
        $this.initFields_AbstractInputAutomationFactory()
        $this.name = $name_l
        $this.jPanel = $jPanel_l
        $this.helpSet = $helpSet_l
        return $this
    }
    [object] jinit_AbstractInputAutomationFactory_2($name_l, $jPanel_l) {
        $this.jinit_InputAutomationModuleFactoryInterface_0()
        $this.initFields_AbstractInputAutomationFactory()
        $this.name = $name_l
        $this.jPanel = $jPanel_l
        $url = [JR]::getClass($this).getResource_1('/help/Help.hs')
        $this.helpSet = [JavaHelpUtil]::getInstance_0().getHelpSet_1($url)
        return $this
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getConfigurationJPanel_0() {
        return $this.jPanel
        return $null
    }
    [object] getHelpSet_0() {
        return $this.helpSet
        return $null
    }
}


