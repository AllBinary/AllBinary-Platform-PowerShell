# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request

class NameSpaceRequestParams : RequestParams {
    [object] $logUtil = $null

    [void] initFields_NameSpaceRequestParams() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_NameSpaceRequestParams_0() {
        $this.jinit_RequestParams_0()
        $this.initFields_NameSpaceRequestParams()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3('Constructing empty', $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] jinit_NameSpaceRequestParams_1([object]$httpServletRequest) {
        $this.jinit_RequestParams_1($httpServletRequest)
        $this.initFields_NameSpaceRequestParams()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3('Constructing from HttpServletRequest', $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] jinit_NameSpaceRequestParams_1([object]$pageContext) {
        $this.jinit_RequestParams_1($pageContext)
        $this.initFields_NameSpaceRequestParams()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3('Constructing from PageContext', $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] createPackageNode_3($document, $packageName, $packagePropertiesHashMap) {
        $node = $document.createElement_1($packageName)
        $propertyKeySet = $packagePropertiesHashMap.keySet_0()
        $propertyKeySetArray = $propertyKeySet.toArray_0()
        $size = $propertyKeySetArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $propertyName = $propertyKeySetArray[$index]
            $propertyValue = $packagePropertiesHashMap.get_1($propertyName)
            $propertyNode = [ModDomHelper]::createTextNode_3($document, $propertyName, $propertyValue)
            $node.appendChild_1($propertyNode)
        }
        return $node
        return $null
    }
    [object] createPackageMultiNode_4($document, $nameSpaceRequestParam, $packageName, $packagePropertiesHashMap) {
        $beginIndex = $packageName.indexOf_1(91)
        $indexValue = $packageName.substring_2([JR]::i32($beginIndex + 1), [JR]::i32($packageName.length_0() - 1))
        $multiElementPackage = $packageName.substring_2(0, $beginIndex)
        $selectedValue = $nameSpaceRequestParam.getValue_0()
        $propertyValue = $packagePropertiesHashMap.get_1([DomData]::VALUE)
        if (($propertyValue.compareTo_1([NameSpaceRequestParamData]::VALUE) -ne 0)) {
            $selectedValue = $propertyValue
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3(((((("`nAppending Multinode Element: " + $multiElementPackage) + '[') + $indexValue) + '] ') + $selectedValue), $this, 'createPackageMultiNode')
        }
        $nextNode = [ModDomHelper]::createNameValueNodes_3($document, $multiElementPackage, $selectedValue)
        $indexNode = [ModDomHelper]::createTextNode_3($document, [DomData]::INDEX, $indexValue)
        $nextNode.appendChild_1($indexNode)
        return $nextNode
        return $null
    }
    [object] getRootNode_3($rootElementPackage, $packagePropertiesHashMap, $document) {
        $rootNode = [DomSearchHelper]::getNodeNoThrow_2($rootElementPackage, $document.getChildNodes_0())
        if (([JR]::isNull($rootNode))) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                $this.logUtil.putF_3((((("`nAppending Document Root: " + "`nElementName: ") + $rootElementPackage) + "`nProperties: ") + $packagePropertiesHashMap.toString_0()), $this, 'getRootNode')
            }
            $node = $this.createPackageNode_3($document, $rootElementPackage, $packagePropertiesHashMap)
            $document.appendChild_1($node)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                $this.logUtil.putF_3(("`nAppended Document Created: " + [XmlDocumentHelper]::toString_1($document)), $this, 'getRootNode')
            }
            return $node
        } else {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                $this.logUtil.putF_3("`nUsing Existing Root Node", $this, 'getRootNode')
            }
            return $rootNode
        }
        return $null
    }
    [object] addNewProperties_3($document, $node, $nextPackagePropertiesHashMap) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1("`nAdding Any New Properties: ").append_1($nextPackagePropertiesHashMap.toString_0()).append_1("`nto node: ").append_1($node.getNodeName_0()).toString_0(), $this, 'addNewProperties')
        }
        $propertyNameSet = $nextPackagePropertiesHashMap.keySet_0()
        $propertyNameSetArray = $propertyNameSet.toArray_0()
        $size = $propertyNameSetArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextPropertyName = $propertyNameSetArray[$index]
            $propertyValue = [StringUtil]::getInstance_0().getNonNull_1($nextPackagePropertiesHashMap.get_1($nextPropertyName))
            $valueNode = [DomSearchHelper]::getNodeNoThrow_2($nextPropertyName, $node.getChildNodes_0())
            if ((-not [JR]::isNull($valueNode))) {
                $existingElementNodeTextNodeValue = [DomNodeHelper]::getTextNodeValue_1($valueNode)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                    $this.logUtil.putF_3((((((((("`nIf property: `"" + $nextPropertyName) + " is the same as:`n") + 'Node: ') + [JR]::str($node.getNodeName_0())) + ' then: ') + $propertyValue) + '==') + $existingElementNodeTextNodeValue), $this, 'addNewProperties')
                }
                if (($propertyValue.compareTo_1($existingElementNodeTextNodeValue) -ne 0)) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                        $this.logUtil.putF_3('At least one Property from NameSpaceRequest Package was different from Node', $this, 'addNewProperties')
                    }
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('Property Modifications Should Not Occur'))
                }
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                    $this.logUtil.putF_3(((('Adding a new Property: ' + $nextPropertyName) + '=') + $propertyValue), $this, 'addNewProperties')
                }
                $newPropertyNode = [ModDomHelper]::createTextNode_3($document, $nextPropertyName, $propertyValue)
                $node.appendChild_1($newPropertyNode)
            }
        }
        return $node
        return $null
    }
    [object] isElementValueTextNodeEqual_2($nextPackagePropertiesHashMap, $node) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3(((("`nComparing the value property in: " + $nextPackagePropertiesHashMap.toString_0()) + "`nto node child leaves of node: ") + [JR]::str($node.getNodeName_0())), $this, 'isElementValueTextNodeEqual')
        }
        $propertyValue = $nextPackagePropertiesHashMap.get_1([DomData]::VALUE)
        $valueNode = [DomSearchHelper]::getNodeNoThrow_2([DomData]::VALUE, $node.getChildNodes_0())
        if ((-not [JR]::isNull($valueNode))) {
            $existingElementNodeTextNodeValue = [DomNodeHelper]::getTextNodeValue_1($valueNode)
            if (($propertyValue.compareTo_1($existingElementNodeTextNodeValue) -eq 0)) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                    $this.logUtil.putF_3('Value Node is the same', $this, 'isElementValueTextNodeEqual')
                }
                return $true
            }
        } else {
            return $true
        }
        return $false
        return $null
    }
    [object] isElementValueTextNodeUnique_2($nextPackagePropertiesHashMap, $elementNodeVector) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3((("`nComparing Properties of: " + [JR]::str($elementNodeVector.size_0())) + ' Nodes'), $this, 'isElementValueTextNodeUnique')
        }
        $size = $elementNodeVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $existingElementNode = $elementNodeVector.get_1($index)
            if ($this.isElementValueTextNodeEqual_2($nextPackagePropertiesHashMap, $existingElementNode)) {
                return $index
            }
        }
        return [JR]::i32(-1)
        return $null
    }
    [object] addChildren_3($document, $rootNode, $nameSpaceRequestParam) {
        $node = $rootNode
        $packageVector = $nameSpaceRequestParam.getPackages_0()
        $size = $packageVector.size_0()
        $index = 1
        for (; ($index -lt $size); $index++) {
            $nextPackageName = $packageVector.get_1($index)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1("`nTrying to Add Child to Node: ").append_1($node.getNodeName_0()).append_1("`nwith new PackageName: ").append_1($nextPackageName).toString_0(), $this, 'addChildren')
            }
            $nextPackagePropertiesHashMap = $nameSpaceRequestParam.getPackageProperties_1($index)
            $elementNodeVector = [DomSearchHelper]::getAllNodesNoThrow_2($nextPackageName, $node.getChildNodes_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                $this.logUtil.putF_3((("`nDocument Contains " + [JR]::str($elementNodeVector.size_0())) + ' Node(s) With Same Name'), $this, 'addChildren')
            }
            $isElementValueTextNodeUniqueIndex = $this.isElementValueTextNodeUnique_2($nextPackagePropertiesHashMap, $elementNodeVector)
            if ((((($elementNodeVector.size_0() -eq 0) -or ($isElementValueTextNodeUniqueIndex -eq [JR]::i32(-1)))) -and (-not $nextPackageName.endsWith_1([CommonSeps]::getInstance_0().BRACKET_CLOSE)))) {
                $nextNode = $this.createPackageNode_3($document, $nextPackageName, $nextPackagePropertiesHashMap)
                $node.appendChild_1($nextNode)
                $node = $nextNode
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                    $this.logUtil.putF_3(("`nAppended Package: " + [JR]::str($node.getNodeName_0())), $this, 'addChildren')
                    $this.logUtil.putF_3(("`nAppended Document Created: " + [XmlDocumentHelper]::toString_1($document)), $this, 'addChildren')
                }
            } elseif ($nextPackageName.endsWith_1([CommonSeps]::getInstance_0().BRACKET_CLOSE)) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                    $this.logUtil.putF_3('Package is MultiNode: just append', $this, 'addChildren')
                }
                $nextNode = $this.createPackageMultiNode_4($document, $nameSpaceRequestParam, $nextPackageName, $nextPackagePropertiesHashMap)
                $node.appendChild_1($nextNode)
                $node = $nextNode
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                    $this.logUtil.putF_3(("`nAppended Multinode Element: " + [XmlDocumentHelper]::toString_1($document)), $this, 'addChildren')
                }
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                    $this.logUtil.putF_3('Value Node already exists: Now compare (properties to leaf nodes)', $this, 'addChildren')
                }
                $nodeNameDuplicateNode = $elementNodeVector.get_1($isElementValueTextNodeUniqueIndex)
                $node = $this.addNewProperties_3($document, $nodeNameDuplicateNode, $nextPackagePropertiesHashMap)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                    $this.logUtil.putF_3("`nDuplicate Node Found: Moving to next child ^", $this, 'addChildre')
                }
            }
        }
        return $document
        return $null
    }
    [object] addNameSpace_3($key_l, $value_l, $document) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('NameSpace key: ').append_1($key_l).append_1(' Value: ').append_1($value_l).toString_0(), $this, 'addNameSpace')
        }
        $nameSpaceRequestParam = [NameSpaceRequestParam]::new().jinit_NameSpaceRequestParam_2($key_l, $value_l)
        $packageVector = $nameSpaceRequestParam.getPackages_0()
        $size = $packageVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $packageName = $packageVector.get_1($index)
            $packagePropertiesHashMap = $nameSpaceRequestParam.getPackageProperties_1($packageVector.indexOf_1($packageName))
            $rootNode = $this.getRootNode_3($packageName, $packagePropertiesHashMap, $document)
            if (($index -lt [JR]::i32($size - 1))) {
                return $this.addChildren_3($document, $rootNode, $nameSpaceRequestParam)
            }
        }
        return $document
        return $null
    }
    [object] toHashMap_0() {
        $document = [DomDocumentHelper]::create_0()
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $keys = $this.getMap_0().keySet_0()
        $keyArray = $keys.toArray_0()
        $keySize = $keyArray.Length
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3(('NameSpace Request Size: ' + [JR]::str($keys.size_0())), $this, 'toHashMap')
        }
        $i = 0
        for (; ($i -lt $keySize); $i++) {
            $key_l = $keyArray[$i]
            $anyType = $this.getMap_0().get_1($key_l)
            $className = [JR]::getClass($anyType).getName_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                $this.logUtil.putF_3(('Request Param Class: ' + $className), $this, 'toHashMap')
            }
            if ([JR]::instanceOf($this.getMap_0().get_1($key_l), [JString])) {
                $value_l = $this.getMap_0().get_1($key_l)
                if (($key_l.indexOf_1([NameSpaceRequestParamData]::NAME) -lt 0)) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                        $this.logUtil.putF_3(((('Not NameSpace key: ' + $key_l) + ' Value: ') + $value_l), $this, 'toHashMap()')
                    }
                    $hashMap.put_2([JString]::newString_1($key_l), [JString]::newString_1($value_l))
                } else {
                    $document = $this.addNameSpace_3([JString]::newString_1($key_l), [JString]::newString_1($value_l), $document)
                }
            } elseif ([JR]::instanceOf($this.getMap_0().get_1($key_l), [array])) {
                $values = $this.getMap_0().get_1($key_l)
                if (($key_l.indexOf_1([NameSpaceRequestParamData]::NAME) -lt 0)) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                        $this.logUtil.putF_3(((('Not NameSpace key: ' + $key_l) + ' Value: ') + $values[0]), $this, 'toHashMap()')
                    }
                    $hashMap.put_2([JString]::newString_1($key_l), [JString]::newString_1($values[0]))
                } else {
                    $document = $this.addNameSpace_3([JString]::newString_1($key_l), [JString]::newString_1($values[0]), $document)
                }
            }
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3(((((('NameSpaceRequestParams: ' + $this.getMap_0().toString_0()) + "`ntoHashMap(): ") + $hashMap.toString_0()) + "`nDocument Created: ") + [XmlDocumentHelper]::toString_1($document)), $this, 'toHashMap()')
        }
        $hashMap.put_2([NameSpaceRequestParamData]::DOCUMENT, $document)
        return $hashMap
        return $null
    }
}


