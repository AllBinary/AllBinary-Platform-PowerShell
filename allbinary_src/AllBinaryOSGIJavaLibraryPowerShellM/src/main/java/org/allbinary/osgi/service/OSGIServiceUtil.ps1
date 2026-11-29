# Generated Code Do Not Modify
# package org.allbinary.osgi.service

class OSGIServiceUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static OSGIServiceUtil() {
        [OSGIServiceUtil]::instance = [OSGIServiceUtil]::new().jinit_OSGIServiceUtil_0()
    }

    [void] initFields_OSGIServiceUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [OSGIServiceUtil]::instance
        return $null
    }
    [object] jinit_OSGIServiceUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_OSGIServiceUtil()
        return $this
    }
    [object] getServicesObjectVector_2($bundleContext, $serviceReferences) {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        if ((-not [JR]::isNull($serviceReferences))) {
            $size = $serviceReferences.Length
            $this.logUtil.putF_3(('Service References: ' + [JR]::str($size)), $this, 'getServicesObjectVector')
            $index = 0
            for (; ($index -lt $size); $index++) {
                $serviceReference = $serviceReferences[$index]
                if ((-not [JR]::isNull($serviceReference))) {
                    $osgiServiceInterface = $bundleContext.getService_1($serviceReference)
                    if (([JR]::isNull($osgiServiceInterface))) {
                        throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Service For Reference'))
                    }
                    $vector.add_1($osgiServiceInterface)
                }
            }
        }
        return $vector
        return $null
    }
}


