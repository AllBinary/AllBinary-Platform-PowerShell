# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom.document

class DocumentToNode : JObject {
    static [object] $XMLROOT = "<?xml version=`"1.0`" encoding=`"UTF-8`"?>"
    static [object] $XMLROOTSTART = '<?xml'
    static [object] $XMLROOTEND = '?>'
    static [object] $XMLJSPROOTSTART = '<jsp:root'
    static [object] $XMLEND = '>'
    static [object] $XMLJSPROOTENDSTART = '</jsp:root'

    [void] initFields_DocumentToNode() {
    }
    [object] jinit_DocumentToNode_0() {
        $this.jinit_JObject_0()
        $this.initFields_DocumentToNode()
        return $this
    }
    static [object] convertDocumentToNodeString_1($documentString) {
        $documentString = [DocumentToNode]::remove_3($documentString, [DocumentToNode]::XMLJSPROOTSTART, [DocumentToNode]::XMLEND)
        $documentString = [DocumentToNode]::remove_3($documentString, [DocumentToNode]::XMLJSPROOTENDSTART, [DocumentToNode]::XMLEND)
        $replaceXmlRoot = [Replace]::new().jinit_Replace_2([DocumentToNode]::XMLROOT, [StringUtil]::getInstance_0().EMPTY_STRING)
        return $replaceXmlRoot.all_1($documentString)
        return $null
    }
    static [object] removeXmlDefinitionFromDocumentString_1($documentString) {
        return [DocumentToNode]::remove_3($documentString, [DocumentToNode]::XMLROOTSTART, [DocumentToNode]::XMLROOTEND)
        return $null
    }
    static [object] remove_3($documentString, $start, $end) {
        $startIndex = 0
        while ((-not [JR]::eq((($startIndex = $documentString.indexOf_1($start))), [JR]::i32(-1)))) {
            if (($startIndex -ge 0)) {
                $endIndex = $documentString.indexOf_2($end, $startIndex)
                if (($endIndex -ge 0)) {
                    $startString = $documentString.substring_2(0, $startIndex)
                    $resultString = $documentString.substring_1([JR]::i32($endIndex + 1))
                    return ($startString + $resultString)
                }
            }
        }
        return $documentString
        return $null
    }
}


