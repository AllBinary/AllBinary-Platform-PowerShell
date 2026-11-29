# Generated Code Do Not Modify
# package org.allbinary.business.user

class UserDomNode : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $dataMappingInterface = $null

    [void] initFields_UserDomNode() {
    }
    [object] jinit_UserDomNode_1($dataMappingInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_UserDomNode()
        $this.dataMappingInterface = $dataMappingInterface_l
        return $this
    }
    [object] toXmlNode_1($document) {
        $EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        $hashMap = $this.dataMappingInterface.toHashMap_0()
        $hashMap.put_2([EntryData]::getInstance_0().LASTMODIFIED, $EMPTY_STRING)
        $hashMap.put_2([EntryData]::getInstance_0().ENCRYPTION, $EMPTY_STRING)
        $hashMap.put_2([UserData]::PASSWORD, $EMPTY_STRING)
        return [ModDomHelper]::createNameValueNodes_3($document, [UserData]::NAME, $hashMap)
        return $null
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] view_0() {
        return $null
        return $null
    }
}


