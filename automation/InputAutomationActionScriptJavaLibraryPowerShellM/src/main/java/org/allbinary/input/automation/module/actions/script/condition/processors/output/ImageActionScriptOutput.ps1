# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

class ImageActionScriptOutput : BasicProfileActionScriptOutput {
    static [string] $jinterfaces = ' ImageActionScriptOutputInterface '
    [object] $logUtil = $null
    [object] $saved = $false
    [object] $display = $false
    [object] $imageTypes = $null
    [object] $actionScriptOutputJPanel = $null
    static [object] $NAME = 'Captures'

    [void] initFields_ImageActionScriptOutput() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.saved = $false
        $this.display = $false
    }
    [object] jinit_ImageActionScriptOutput_1($node) {
        $this.jinit_BasicProfileActionScriptOutput_2([ImageActionScriptOutput]::NAME, $node)
        $this.initFields_ImageActionScriptOutput()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $actionNode = [DomSearchHelper]::getNode_2([ImageActionScriptOutputData]::NAME, $node.getChildNodes_0())
        if ((-not [JR]::isNull($actionNode))) {
            $nodeList = $actionNode.getChildNodes_0()
            $index = 0
            for (; ($index -lt $nodeList.getLength_0()); $index++) {
                $childNode = $nodeList.item_1($index)
                if (($childNode.getNodeName_0().compareTo_1([ImageActionScriptOutputData]::SAVE) -eq 0)) {
                    $booleanString = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.setSaved_1($booleanString.booleanValue_0())
                } elseif (($childNode.getNodeName_0().compareTo_1([ImageActionScriptOutputData]::DISPLAY) -eq 0)) {
                    $booleanString = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.setSaved_1($booleanString.booleanValue_0())
                } elseif (($childNode.getNodeName_0().compareTo_1([ImageActionScriptOutputData]::TYPES) -eq 0)) {
                    $this.setImageTypes_1([ImageTypes]::new().jinit_ImageTypes_1($childNode))
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('Action Script Output Unknown Node'))
                }
            }
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Action Script Output Node Null'))
        }
        $this.setAllowsChildren_1($false)
        $this.actionScriptOutputJPanel = [ImageActionScriptOutputJPanel]::new().jinit_ImageActionScriptOutputJPanel_1($this)
        return $this
    }
    [object] jinit_ImageActionScriptOutput_0() {
        $this.jinit_BasicProfileActionScriptOutput_1([ImageActionScriptOutput]::NAME)
        $this.initFields_ImageActionScriptOutput()
        $this.setImageTypes_1([ImageTypes]::new().jinit_ImageTypes_0())
        $this.setAllowsChildren_1($false)
        $this.actionScriptOutputJPanel = [ImageActionScriptOutputJPanel]::new().jinit_ImageActionScriptOutputJPanel_1($this)
        return $this
    }
    [object] getActionScriptOutputJPanel_0() {
        return $this.actionScriptOutputJPanel
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([ImageActionScriptOutputData]::DISPLAY, [JBoolean]::toString_1($this.isDisplay_0()))
        $hashMap.put_2([ImageActionScriptOutputData]::SAVE, [JBoolean]::toString_1($this.isSaved_0()))
        $this.logUtil.putF_3(('HashMap: ' + $hashMap.toString_0()), $this, 'toHashMap()')
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = ([BasicProfileActionScriptOutput]$this).toXmlNode_1($document)
        $newNode = [ModDomHelper]::createNodeWithValueNodes_3($document, [ImageActionScriptOutputData]::NAME, $this.toHashMap_0())
        $newNode.appendChild_1($this.getImageTypes_0().toXmlNode_1($document))
        $node.appendChild_1($newNode)
        return $node
        return $null
    }
    [void] process_1($frame) {
        [ImageActionScriptOutputProcessor]::process_2($this, $frame)
    }
    [void] showDialog_0() {
        $this.actionScriptOutputJPanel.getCapturedImageActionJDialog_0().setVisible_1($true)
    }
    [object] isSaved_0() {
        return $this.saved
        return $null
    }
    [void] setSaved_1($saved_l) {
        $this.saved = $saved_l
    }
    [object] isDisplay_0() {
        return $this.display
        return $null
    }
    [void] setDisplay_1($display_l) {
        $this.display = $display_l
    }
    [object] future_toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1(' Is Save: ')
        $stringBuffer.appendboolean_1($this.isSaved_0())
        $stringBuffer.append_1(' Is Display: ')
        $stringBuffer.appendboolean_1($this.isDisplay_0())
        $stringBuffer.append_1(' ')
        $stringBuffer.append_1($this.getImageTypes_0().toString_0())
        return $stringBuffer.toString_0()
        return $null
    }
    [void] log_0() {
        $this.logUtil.putF_3($this.future_toString_0(), $this, 'log')
    }
    [object] getImageTypes_0() {
        return $this.imageTypes
        return $null
    }
    [void] setImageTypes_1($imageTypes_l) {
        $this.imageTypes = $imageTypes_l
    }
}


