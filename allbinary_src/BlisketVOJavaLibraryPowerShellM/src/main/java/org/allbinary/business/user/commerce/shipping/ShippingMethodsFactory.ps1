# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping

class ShippingMethodsFactory : JObject {
    [object] $defaultShippingMethodInterface = $null
    [object] $document = $null
    [object] $shippingVector = $null
    static [object] $SHIPPINGMETHODSFILEPATHSTRING = $null
    static [object] $SHIPPINGMETHODSFILENAME = 'shippingMethods.xml'

    static ShippingMethodsFactory() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $sep = [AbPathData]::getInstance_0().SEPARATOR
        $stringBuffer.append_1($sep)
        $stringBuffer.append_1('generic')
        $stringBuffer.append_1($sep)
        $stringBuffer.append_1('shipping')
        $stringBuffer.append_1($sep)
        [ShippingMethodsFactory]::SHIPPINGMETHODSFILEPATHSTRING = $stringBuffer.toString_0()
    }

    [void] initFields_ShippingMethodsFactory() {
    }
    
    [object] jinit_ShippingMethodsFactory_2($abeClientInformation, $storeFrontInterface) {
        $this.jinit_JObject_0()
        $this.initFields_ShippingMethodsFactory()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $sep = [AbPathData]::getInstance_0().SEPARATOR
        $stringBuffer.append_1([URLGLOBALS]::getMainPath_0())
        $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
        $stringBuffer.append_1($storeFrontInterface.getName_0())
        $stringBuffer.append_1($sep)
        $stringBuffer.append_1([ShippingMethodsFactory]::SHIPPINGMETHODSFILEPATHSTRING)
        $abPath = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [ShippingMethodsFactory]::SHIPPINGMETHODSFILENAME)
        $data = [CryptFileReader]::new().jinit_CryptFileReader_2([TransformInfoObjectConfigData]::getInstance_0().UNCRYPTED_EXTENSION, [TransformInfoObjectConfigData]::getInstance_0().ENCRYPTED_EXTENSION).get_1($abPath)
        $this.document = [DomDocumentHelper]::create_1($data)
        $this.shippingVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $nodeList = $this.document.getElementsByTagName_1([ShippingMethodsData]::NAME)
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $node = $nodeList.item_1($index)
            $shippingMethodNodeChildren = $node.getChildNodes_0()
            $shippingMethodNameNode = [DomSearchHelper]::getNode_2([ShippingMethodData]::NAME, $shippingMethodNodeChildren)
            $classNameNode = [DomSearchHelper]::getNode_2([DynamicObjectData]::NAME, $shippingMethodNameNode.getChildNodes_0())
            $shippingMethodClassName = [DomNodeHelper]::getTextNodeValue_1($classNameNode)
            $shippingMethodInterface = [AbeFactory]::getInstance_0().getInstance_2($abeClientInformation, $shippingMethodClassName)
            $this.shippingVector.add_1($shippingMethodInterface)
            $defaultShippingMethodNameNode = [DomSearchHelper]::getNode_2([ShippingMethodData]::DEFAULT, $shippingMethodNameNode.getChildNodes_0())
            $defaultShippingMethodNameNodeValue = [DomNodeHelper]::getTextNodeValue_1($defaultShippingMethodNameNode)
            if (((-not [JR]::isNull($defaultShippingMethodNameNodeValue)) -and ($defaultShippingMethodNameNodeValue.compareTo_1([ShippingMethodData]::DEFAULT) -eq 0))) {
                $this.defaultShippingMethodInterface = $shippingMethodInterface
            }
        }
        if (($this.shippingVector.size_0() -lt 1)) {
            $this.defaultShippingMethodInterface = [BasicWeightShippingModuleView]::new().jinit_BasicWeightShippingModuleView_0()
            $this.shippingVector.add_1($this.defaultShippingMethodInterface)
            $this.shippingVector.add_1([NoShippingModuleView]::new().jinit_NoShippingModuleView_0())
        }
        return $this
    }
    [object] getInstance_0() {
        return $this.shippingVector
        return $null
    }
    [object] getDefaultInstance_0() {
        return $this.defaultShippingMethodInterface
        return $null
    }
}


