# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration

class ContextConfigurationDomDocumentMapping : JObject {
    static [string] $jinterfaces = ' DomDocumentMappingInterface '
    [object] $contextConfigurationInterface = $null

    [void] initFields_ContextConfigurationDomDocumentMapping() {
    }
    [object] jinit_ContextConfigurationDomDocumentMapping_1($contextConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_ContextConfigurationDomDocumentMapping()
        $this.contextConfigurationInterface = $contextConfigurationInterface_l
        return $this
    }
    [object] toXmlDoc_0() {
        $document = [DomDocumentHelper]::create_0()
        $node = [ContextConfigurationView]::new().jinit_ContextConfigurationView_1($this.contextConfigurationInterface).toXmlNode_1($document)
        $document.appendChild_1($node)
        return $document
        return $null
    }
    [object] toDomDocumentString_0() {
        return [XmlDocumentHelper]::toString_1($this.toXmlDoc_0())
        return $null
    }
}


