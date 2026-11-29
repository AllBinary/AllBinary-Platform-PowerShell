# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class DirectoryDataModel : JObject {
    static [string] $jinterfaces = ' DomNodeInterface TransformInterface '
    [object] $fileBasicArrayList = $null
    [object] $transformDocumentInterface = $null
    [object] $NO_TYPE = 0

    [void] initFields_DirectoryDataModel() {
        $this.NO_TYPE = 0
    }
    [object] jinit_DirectoryDataModel_1($file) {
        $this.jinit_JObject_0()
        $this.initFields_DirectoryDataModel()
        $this.fileBasicArrayList = [Directory]::getInstance_0().search_1($file)
        $this.transformDocumentInterface = [TransformDocumentFactory]::getInstance_0()
        return $this
    }
    [object] getTypeId_0() {
        return $this.NO_TYPE
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return $null
        return $null
    }
    [void] setTransformDocumentInterface_1($transformDocumentInterface_l) {
        $this.transformDocumentInterface = $transformDocumentInterface_l
    }
    [object] getTransformDocumentInterface_0() {
        return $this.transformDocumentInterface
        return $null
    }
    [object] toXmlNode_1($document) {
        $dirNode = $document.createElement_1('dir')
        $size = $this.fileBasicArrayList.size_0()
        $nextFile = $null
        $fileNode = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextFile = $this.fileBasicArrayList.get_1($index)
            $fileNode = [FileDomDataModel]::new().jinit_FileDomDataModel_1($nextFile).toXmlNode_1($document)
            $dirNode.appendChild_1($fileNode)
        }
        return $dirNode
        return $null
    }
    [object] toXmlDoc_0() {
        return $this.getTransformDocumentInterface_0().getDoc_0()
        return $null
    }
    [object] view_0() {
        $node = $this.toXmlNode_1($this.getTransformDocumentInterface_0().getDoc_0())
        $this.getTransformDocumentInterface_0().getBaseNode_0().appendChild_1($node)
        return [XmlDocumentHelper]::toString_1($this.getTransformDocumentInterface_0().getDoc_0())
        return $null
    }
}


