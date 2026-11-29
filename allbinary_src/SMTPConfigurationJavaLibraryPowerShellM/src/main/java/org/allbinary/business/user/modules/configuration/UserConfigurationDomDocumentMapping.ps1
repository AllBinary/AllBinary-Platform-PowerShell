# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration

class UserConfigurationDomDocumentMapping : JObject {
    static [string] $jinterfaces = ' DomDocumentMappingInterface '
    [object] $userConfigurationInterface = $null

    [void] initFields_UserConfigurationDomDocumentMapping() {
    }
    [object] jinit_UserConfigurationDomDocumentMapping_1($userConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_UserConfigurationDomDocumentMapping()
        $this.userConfigurationInterface = $userConfigurationInterface_l
        return $this
    }
    [object] toXmlDoc_0() {
        $document = [DomDocumentHelper]::create_0()
        $node = [UserConfigurationView]::new().jinit_UserConfigurationView_1($this.userConfigurationInterface).toXmlNode_1($document)
        $document.appendChild_1($node)
        return $document
        return $null
    }
    [object] toDomDocumentString_0() {
        return [XmlDocumentHelper]::toString_1($this.toXmlDoc_0())
        return $null
    }
}


