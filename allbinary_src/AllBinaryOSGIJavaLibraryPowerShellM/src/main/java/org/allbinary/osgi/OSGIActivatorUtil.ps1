# Generated Code Do Not Modify
# package org.allbinary.osgi

class OSGIActivatorUtil : JObject {

    [void] initFields_OSGIActivatorUtil() {
    }
    [object] jinit_OSGIActivatorUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_OSGIActivatorUtil()
        return $this
    }
    static [void] registerAsService_3($bundleContext, $anyType, $serviceName) {
        [OSGIActivatorUtil]::registerAsService_4($bundleContext, $anyType, $serviceName, [StdUtil]::getInstance_0().createHashtable_0())
    }
    static [void] registerAsService_4($bundleContext, $anyType, $serviceName, $properties) {
        $serviceRegistration = $bundleContext.registerService_3($serviceName, $anyType, $properties)
        $serviceReference = $serviceRegistration.getReference_0()
        $serviceReference = $bundleContext.getServiceReference_1($serviceName)
        if (([JR]::eq($serviceReference, [NullServiceReferenceFactory]::getInstance_0().NULL_SERVICE_REFERENCE))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Such Service Reference'))
        }
    }
}


