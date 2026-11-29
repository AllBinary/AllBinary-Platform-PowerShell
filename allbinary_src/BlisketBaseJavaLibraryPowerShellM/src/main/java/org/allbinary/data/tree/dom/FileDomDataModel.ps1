# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class FileDomDataModel : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $file = $null

    [void] initFields_FileDomDataModel() {
    }
    [object] jinit_FileDomDataModel_1($file_l) {
        $this.jinit_JObject_0()
        $this.initFields_FileDomDataModel()
        $this.file = $file_l
        return $this
    }
    [object] toXmlNode_1($document) {
        $tableMappingInterface = [FileTableMapping]::new().jinit_FileTableMapping_1($this.file)
        $hashMap = $tableMappingInterface.toHashMap_0()
        return [ModDomHelper]::createNodeWithValueNodes_3($document, 'file', $hashMap)
        return $null
    }
}


