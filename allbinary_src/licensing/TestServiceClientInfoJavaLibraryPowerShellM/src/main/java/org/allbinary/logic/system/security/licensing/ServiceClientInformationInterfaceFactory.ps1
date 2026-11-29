# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class ServiceClientInformationInterfaceFactory : JObject {
    static [object] $instance = $null

    static ServiceClientInformationInterfaceFactory() {
        [ServiceClientInformationInterfaceFactory]::instance = [TestClientInformation]::new().jinit_TestClientInformation_0()
    }

    [void] initFields_ServiceClientInformationInterfaceFactory() {
    }

    [object] jinit_ServiceClientInformationInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ServiceClientInformationInterfaceFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ServiceClientInformationInterfaceFactory]::instance
        return $null
    }
}


