# Generated Code Do Not Modify
# package org.allbinary.osgi.service

class InputAutomationServiceConsumer : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $osgiServiceUtil = $null
    [object] $registryName = $null
    [object] $bundleContext = $null
    [object] $osgiServiceVisitorInterface = $null

    [void] initFields_InputAutomationServiceConsumer() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.osgiServiceUtil = [OSGIServiceUtil]::getInstance_0()
    }
    [object] jinit_InputAutomationServiceConsumer_3($registryName_l, $bundleContext_l, $osgiServiceVisitorInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationServiceConsumer()
        $this.setRegistryName_1($registryName_l)
        $this.setBundleContext_1($bundleContext_l)
        $this.setOsgiServiceVisitorInterface_1($osgiServiceVisitorInterface_l)
        return $this
    }
    [void] process_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.PROCESS)
        $vector = $this.osgiServiceUtil.getServicesObjectVector_2($this.getBundleContext_0(), $this.getServiceReferences_0())
        $this.logUtil.putF_3((('Processing ' + [JR]::str($vector.size_0())) + ' Services'), $this, $this.commonStrings.PROCESS)
        $size = $vector.size_0()
        $osgiServiceInterface = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $osgiServiceInterface = $vector.get_1($index)
            if ((-not $this.getOsgiServiceVisitorInterface_0().visit_1($osgiServiceInterface))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Unable to process service: ' + [JR]::str($osgiServiceInterface))))
            }
        }
    }
    [object] getServiceReferences_0() {
        return $this.getBundleContext_0().getServiceReferences_2($this.getRegistryName_0(), $null)
        return $null
    }
    [object] getBundleContext_0() {
        return $this.bundleContext
        return $null
    }
    [void] setBundleContext_1($aBundleContext) {
        $this.bundleContext = $aBundleContext
    }
    [object] getRegistryName_0() {
        return $this.registryName
        return $null
    }
    [void] setRegistryName_1($registryName_l) {
        $this.registryName = $registryName_l
    }
    [object] getOsgiServiceVisitorInterface_0() {
        return $this.osgiServiceVisitorInterface
        return $null
    }
    [void] setOsgiServiceVisitorInterface_1($osgiServiceVisitorInterface_l) {
        $this.osgiServiceVisitorInterface = $osgiServiceVisitorInterface_l
    }
}


