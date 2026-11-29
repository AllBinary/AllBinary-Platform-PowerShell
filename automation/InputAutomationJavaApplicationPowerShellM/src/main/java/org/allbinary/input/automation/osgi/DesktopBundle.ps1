# Generated Code Do Not Modify
# package org.allbinary.input.automation.osgi

class DesktopBundle : JObject {
    [object] $bundle = $null
    static [object] $DESKTOP_SYMBOLIC_NAME = 'org.knopflerfish.bundle.desktop'

    [void] initFields_DesktopBundle() {
    }
    [object] jinit_DesktopBundle_0() {
        $this.jinit_JObject_0()
        $this.initFields_DesktopBundle()
        $bundleContext = [InputAutomationBundleActivator]::getBundleContext_0()
        if ((-not [JR]::isNull($bundleContext))) {
            $bundleArray = $bundleContext.getBundles_0()
            $index = 0
            for (; ($index -lt $bundleArray.Length); $index++) {
                $bundle_l = $bundleArray[$index]
                $symbolicName = $bundle_l.getSymbolicName_0()
                if (($symbolicName.compareTo_1([DesktopBundle]::DESKTOP_SYMBOLIC_NAME) -eq 0)) {
                    $this.bundle = $bundle_l
                }
            }
        } else {
            $textJDialog = [BasicTextJDialog]::new().jinit_BasicTextJDialog_1('BundlContext is Null')
            $textJDialog.setVisible_1($true)
        }
        return $this
    }
    [void] start_0() {
        $this.bundle.start_0()
    }
}


