# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer

class CustomizerUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static CustomizerUtil() {
        [CustomizerUtil]::instance = [CustomizerUtil]::new().jinit_CustomizerUtil_0()
    }

    [void] initFields_CustomizerUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [CustomizerUtil]::instance
        return $null
    }
    [object] jinit_CustomizerUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_CustomizerUtil()
        return $this
    }
    [object] getTransformInfoInterfaceToCustomize_2($customizerTransformInfoInterface, $transformInfoInterface) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $customizerTransformInfoInterface.getName_0()), $this, 'getTransformInfoInterfaceToCustomize()')
        }
        $transformInfoEntityInterface = [TransformInfoEntityBuilder]::getInstance_0()
        $viewName = $transformInfoInterface.getName_0()
        $httpTransformInfoInterface = $customizerTransformInfoInterface
        $customizedTransformInfoInterface = $transformInfoEntityInterface.get_3($viewName, $httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0())
        return $customizedTransformInfoInterface
        return $null
    }
    [object] getTransformInfoObjectConfigComponentNodesToCustomize_2($customizerTransformInfoInterface, $transformInfoInterface) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $customizerTransformInfoInterface.getName_0()), $this, 'getTransformInfoObjectConfigComponentNodesToCustomize()')
        }
        $transformInfoEntityInterface = [TransformInfoEntityBuilder]::getInstance_0()
        $viewName = $transformInfoInterface.getName_0()
        $httpTransformInfoInterface = $customizerTransformInfoInterface
        $customizedTransformInfoInterface = $transformInfoEntityInterface.get_3($viewName, $httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0())
        return $this.getTransformInfoObjectConfigComponentNodes_1($customizedTransformInfoInterface)
        return $null
    }
    [object] getTransformInfoObjectConfigComponentNodes_1($transformInfoInterface) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface.getName_0()), $this, 'getTransformInfoObjectConfigComponentNodes()')
        }
        $transformInfoObjectConfigInterface = $transformInfoInterface.getObjectConfigInterface_0()
        return $transformInfoObjectConfigInterface.getTransforms_0()
        return $null
    }
    [object] getTransformInfoObjectConfigGroupComponentNodes_1($transformInfoInterface) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface.getName_0()), $this, 'getTransformInfoObjectConfigComponentNodes()')
        }
        $transformInfoObjectConfigInterface = $transformInfoInterface.getObjectConfigInterface_0()
        return $transformInfoObjectConfigInterface.getGroupTransforms_0()
        return $null
    }
    [void] insert_2($transformInfoInterface, $domNodeInterface) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface.getName_0()), $this, 'insert()')
        }
        $transformInfoEntityInterface = [TransformInfoEntityBuilder]::getInstance_0()
        $allViewsToBeModified = $this.getTransformInfoObjectConfigGroupComponentNodes_1($transformInfoInterface)
        $document = [DomDocumentHelper]::create_0()
        $document.appendChild_1($domNodeInterface.toXmlNode_1($document))
        $documentString = [XmlDocumentHelper]::toString_1($document)
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $stringBuffer.append_1('Total Views For Modification: ')
            $stringBuffer.appendint_1($allViewsToBeModified.size_0())
            $stringBuffer.append_1(' New Xml/Data: ')
            $stringBuffer.append_1($documentString)
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'insert()')
        }
        $transformInfoInterface.setData_1($documentString)
        $size = $allViewsToBeModified.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $transformInfo = $allViewsToBeModified.get_1($index)
            $viewNameOfViewToBeModified = $transformInfo.getName_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1($transformInfoInterface.getName_0())
                $stringBuffer.append_1(' is modifying view: ')
                $stringBuffer.append_1($viewNameOfViewToBeModified)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'insert()')
            }
            $httpTransformInfoInterface = $transformInfoInterface
            $specifiedTransformInfoInterface = $transformInfoEntityInterface.get_3($viewNameOfViewToBeModified, $httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0())
            if (([JR]::isNull($specifiedTransformInfoInterface))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0())
                    $stringBuffer.append_1($transformInfoInterface.getName_0())
                    $stringBuffer.append_1(' is unable to add data to view: ')
                    $stringBuffer.append_1($viewNameOfViewToBeModified)
                    $stringBuffer.append_1(' since it does not exist')
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'insert()')
                }
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3((($transformInfoInterface.getName_0() + ' is adding data to view: ') + $viewNameOfViewToBeModified), $this, 'insert()')
                }
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0())
                    $stringBuffer.append_1($viewNameOfViewToBeModified)
                    $stringBuffer.append_1(' is changing data in ')
                    $stringBuffer.append_1($specifiedTransformInfoInterface.getDataFilePath_0().toString_0())
                    $stringBuffer.append_1(" to the following data:`n")
                    $stringBuffer.append_1($documentString)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'insert()')
                }
                $this.write_2($specifiedTransformInfoInterface, $documentString)
            }
        }
    }
    [void] write_2($specifiedTransformInfoInterface, $documentString) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $specifiedTransformInfoInterface.getName_0()), $this, 'write()')
        }
        $transformInfoEntityInterface = [TransformInfoEntityBuilder]::getInstance_0()
        $specifiedTransformInfoInterface.setData_1($documentString)
        $transformInfoEntityInterface.update_1($specifiedTransformInfoInterface.toHashMap_0())
    }
    [object] getViewDataForComponentsInObjectConfig_1($transformInfoInterface) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface.getName_0()), $this, 'getViewDataForComponentsInObjectConfig()')
        }
        $transformInfoObjectConfigInterface = $transformInfoInterface.getObjectConfigInterface_0()
        $allViewsToBeModified = $transformInfoObjectConfigInterface.getGroupTransforms_0()
        $transformInfoEntityInterface = [TransformInfoEntityBuilder]::getInstance_0()
        $size = $allViewsToBeModified.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextTransformInfoInterface = $allViewsToBeModified.get_1($index)
            $viewNameOfViewToBeModified = $nextTransformInfoInterface.getName_0()
            $httpTransformInfoInterface = $transformInfoInterface
            $specifiedTransformInfoInterface = $transformInfoEntityInterface.get_3($viewNameOfViewToBeModified, $httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0())
            return $specifiedTransformInfoInterface.getDataDocument_0()
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Components Specified in ObjectConfig'))
        return $null
    }
}


