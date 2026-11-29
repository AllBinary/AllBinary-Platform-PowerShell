# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class ClientInformationFactory : JObject {

    [void] initFields_ClientInformationFactory() {
    }

    [object] jinit_ClientInformationFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ClientInformationFactory()
        return $this
    }
    [object] getInstance_0() {
        $logUtil = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $logUtil.putF_3($commonStrings.NOT_IMPLEMENTED, $this, $commonStrings.GET_INSTANCE)
        $stringUtil = [StringUtil]::getInstance_0()
        return [ClientInformation]::new().jinit_ClientInformation_4($stringUtil.NULL_STRING, $stringUtil.NULL_STRING, $stringUtil.NULL_STRING, $stringUtil.NULL_STRING)
        return $null
    }
}


