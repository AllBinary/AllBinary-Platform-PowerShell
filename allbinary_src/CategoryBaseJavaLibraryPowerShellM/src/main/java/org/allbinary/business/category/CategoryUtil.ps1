# Generated Code Do Not Modify
# package org.allbinary.business.category

class CategoryUtil : JObject {

    [void] initFields_CategoryUtil() {
    }
    [object] jinit_CategoryUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_CategoryUtil()
        return $this
    }
    static [object] getPathLevel_1($categoryPath) {
        $count = [StringUtils]::countMatches_2($categoryPath.toString_0(), [AbPathData]::getInstance_0().SEPARATOR)
        return $count
        return $null
    }
    static [object] getNameFromNode_1($node) {
        $attributes = $node.getAttributes_0()
        $attrNode = $attributes.getNamedItem_1([CategoryData]::getInstance_0().LABEL)
        if ((-not [JR]::isNull($attrNode))) {
            return $attrNode.getValue_0()
        } else {
            $labelNode = [DomSearchHelper]::getNodeNoThrow_2([CategoryData]::getInstance_0().LABEL, $node.getChildNodes_0())
            if ((-not [JR]::isNull($labelNode))) {
                return [DomNodeHelper]::getTextNodeValue_1($labelNode)
            }
        }
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
}


