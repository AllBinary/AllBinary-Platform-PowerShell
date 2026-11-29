# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class SimpleTransform : JObject {
    [object] $xsltFilePath = $null
    [object] $dataFilePath = $null

    [void] initFields_SimpleTransform() {
    }
    [object] jinit_SimpleTransform_2($xsltFilePath_l, $dataFilePath_l) {
        $this.jinit_JObject_0()
        $this.initFields_SimpleTransform()
        $this.xsltFilePath = $xsltFilePath_l
        $this.dataFilePath = $dataFilePath_l
        return $this
    }
    [object] transform_0() {
        $inputStream = [AbFileLocalInputStream]::new().jinit_AbFileLocalInputStream_1([AbFile]::createAbFileFromAbPath_1($this.xsltFilePath))
        $document = [DomDocumentHelper]::create_1([AbFileLocalInputStream]::new().jinit_AbFileLocalInputStream_1([AbFile]::createAbFileFromAbPath_1($this.dataFilePath)))
        $result = [XslHelper]::getInstance_0().translate_2([StreamSource]::new().jinit_StreamSource_1($inputStream), [StreamSource]::new().jinit_StreamSource_1([StringBufferInputStream]::new().jinit_StringBufferInputStream_1([XmlDocumentHelper]::toString_1($document))))
        return $result
        return $null
    }
}


