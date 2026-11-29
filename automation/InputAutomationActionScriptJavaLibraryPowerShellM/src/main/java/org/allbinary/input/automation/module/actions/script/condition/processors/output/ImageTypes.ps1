# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

class ImageTypes : JObject {
    [object] $vector = $null

    [void] initFields_ImageTypes() {
        $this.vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_ImageTypes_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageTypes()
        return $this
    }
    [object] jinit_ImageTypes_1($node) {
        $this.jinit_JObject_0()
        $this.initFields_ImageTypes()
        $nodeList = $node.getChildNodes_0()
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $childNode = $nodeList.item_1($index)
            if (($childNode.getNodeName_0().compareTo_1([ImageActionScriptOutputData]::TYPE) -eq 0)) {
                $nextImageTypeString = [DomNodeHelper]::getTextNodeValue_1($childNode)
                $this.getVector_0().add_1([InputImageType]::getInstance_1($nextImageTypeString))
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('ImageTypes Unknown Node'))
            }
        }
        return $this
    }
    static [object] valueOf_1($anyType) {
        $imageTypes = [ImageTypes]::new().jinit_ImageTypes_0()
        $index = 0
        for (; ($index -lt $anyType.Length); $index++) {
            $imageType = [InputImageType]::getInstance_1($anyType[$index])
            $imageTypes.getVector_0().add_1($imageType)
        }
        return $imageTypes
        return $null
    }
    [object] getVector_0() {
        return $this.vector
        return $null
    }
    [object] toXmlNode_1($document) {
        $newNode = $document.createElement_1([ImageActionScriptOutputData]::TYPES)
        $size = $this.vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $imageType = $this.vector.get_1($index)
            $newNode.appendChild_1([ModDomHelper]::createTextNode_3($document, [ImageActionScriptOutputData]::TYPE, $imageType.getName_0()))
        }
        return $newNode
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('ImageTypes: ')
        $size = $this.vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $imageType = $this.vector.get_1($index)
            $stringBuffer.append_1($imageType.getName_0())
            if (($index -lt [JR]::i32($size - 1))) {
                $stringBuffer.append_1(', ')
            }
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


