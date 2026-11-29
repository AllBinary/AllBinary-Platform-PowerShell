# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game.test

class TestModuleFactory : AbstractInputAutomationFactory {
    [object] $blankModuleConfigurationJPanel = $null
    static [object] $NAME = $null

    static TestModuleFactory() {
        [TestModuleFactory]::NAME = ('Test New Game' + [InputAutomationModuleData]::MODULE_NAME_END)
    }

    [void] initFields_TestModuleFactory() {
    }
    [object] jinit_TestModuleFactory_0() {
        $this.jinit_AbstractInputAutomationFactory_2([TestModuleFactory]::NAME, [BlankModuleConfigurationJPanel]::new().jinit_BlankModuleConfigurationJPanel_0())
        $this.initFields_TestModuleFactory()
        return $this
    }
    [object] getName_0() {
        return [TestModuleFactory]::NAME
        return $null
    }
    [object] getConfigurationJPanel_0() {
        return $this.blankModuleConfigurationJPanel
        return $null
    }
    [object] getInstance_0() {
        return $null
        return $null
    }
}


