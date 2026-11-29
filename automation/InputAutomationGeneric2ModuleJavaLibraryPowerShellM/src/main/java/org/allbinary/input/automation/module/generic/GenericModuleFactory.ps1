# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic

class GenericModuleFactory : AbstractInputAutomationFactory {
    static [object] $NAME = $null

    static GenericModuleFactory() {
        [GenericModuleFactory]::NAME = ('Generic' + [InputAutomationModuleData]::MODULE_NAME_END)
    }

    [void] initFields_GenericModuleFactory() {
    }
    [object] jinit_GenericModuleFactory_0() {
        $this.jinit_AbstractInputAutomationFactory_2([GenericModuleFactory]::NAME, [GenericModuleConfigurationJPanel]::new().jinit_GenericModuleConfigurationJPanel_0())
        $this.initFields_GenericModuleFactory()
        return $this
    }
    [object] getInstance_0() {
        $genericProfile = ($this.getConfigurationJPanel_0()).getSelectedGenericProfile_0()
        $inputAutomationActionInterface = [GenericInputAutomationAction]::new().jinit_GenericInputAutomationAction_0()
        return [GenericInputAutomationWorker]::new().jinit_GenericInputAutomationWorker_4($inputAutomationActionInterface, $genericProfile, [NoMotionRectangleConstraints]::new().jinit_NoMotionRectangleConstraints_0(), [NoImageComparatorConstraints]::new().jinit_NoImageComparatorConstraints_0())
        return $null
    }
}


