# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.tax

class TaxFactory : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $TAXATIONFILENAME = $null
    static [object] $instance = $null

    static TaxFactory() {
        [TaxFactory]::instance = [TaxFactory]::new().jinit_TaxFactory_0()
    }

    [void] initFields_TaxFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.TAXATIONFILENAME = 'taxationMethod.xml'
    }
    static [object] getInstance_0() {
        return [TaxFactory]::instance
        return $null
    }
    [object] jinit_TaxFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TaxFactory()
        return $this
    }
    [object] getInstance_2($abeClientInformation, $storeFrontInterface) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([URLGLOBALS]::getMainPath_0())
        $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
        $stringBuffer.append_1($storeFrontInterface.getName_0())
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $stringBuffer.append_1('generic')
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $stringBuffer.append_1('taxes')
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $abPath = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), $this.TAXATIONFILENAME)
        $transformInfoObjectConfigData = [TransformInfoObjectConfigData]::getInstance_0()
        $data = [CryptFileReader]::new().jinit_CryptFileReader_2($transformInfoObjectConfigData.UNCRYPTED_EXTENSION, $transformInfoObjectConfigData.ENCRYPTED_EXTENSION).get_1($abPath)
        $document = [DomDocumentHelper]::create_1($data)
        $taxNameNodeList = $document.getElementsByTagName_1([TaxData]::NAME)
        $index = 0
        for (; ($index -lt $taxNameNodeList.getLength_0()); $index++) {
            $node = $taxNameNodeList.item_1($index)
            $nodeList = $node.getChildNodes_0()
            if ((-not [JR]::isNull($nodeList))) {
                $classNameNode = [DomSearchHelper]::getNode_2([DynamicObjectData]::NAME, $nodeList)
                if ((-not [JR]::isNull($classNameNode))) {
                    $className = [DomNodeHelper]::getTextNodeValue_1($classNameNode)
                    return [AbeFactory]::getInstance_0().getInstance_2($abeClientInformation, $className)
                } else {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAX)) {
                        $this.logUtil.putF_3('Class Node Null', $this, $this.commonStrings.GET_INSTANCE)
                    }
                }
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAX)) {
                    $this.logUtil.putF_3('Tax Name Node Node Children', $this, $this.commonStrings.GET_INSTANCE)
                }
            }
        }
        return [SimpleStateTaxModule]::new().jinit_SimpleStateTaxModule_0()
        return $null
    }
}


