# Generated Code Do Not Modify
# package org.allbinary.game.midlet

class SpecialDemoGameMidlet : DemoGameMidlet {

    [void] initFields_SpecialDemoGameMidlet() {
    }
    [object] jinit_SpecialDemoGameMidlet_4($clientInformationFactory, $licenseLoadingType, $demoSetupFactory, $licenseCheckRunnableFactory) {
        $this.jinit_DemoGameMidlet_1($clientInformationFactory)
        $this.initFields_SpecialDemoGameMidlet()
        return $this
    }
    [void] initView_0() {
    }
    [void] preInit_0() {
        [LicenseServerInitFileUtil]::new().jinit_LicenseServerInitFileUtil_0().init_0()
    }
}


