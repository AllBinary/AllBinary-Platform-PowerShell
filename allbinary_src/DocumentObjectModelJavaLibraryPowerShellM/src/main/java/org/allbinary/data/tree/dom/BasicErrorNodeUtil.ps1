# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class BasicErrorNodeUtil : JObject {

    [void] initFields_BasicErrorNodeUtil() {
    }
    [object] jinit_BasicErrorNodeUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicErrorNodeUtil()
        return $this
    }
    static [object] get_2($document, $errorText) {
        try {
            $node = $document.createElement_1([ErrorData]::getInstance_0().NAME)
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [ErrorData]::getInstance_0().TEXT, $errorText))
            return $node
        } catch {
            $jcaughtN66901 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66901, [Exception])) {
                $e = $jcaughtN66901
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Error Node Creation Failure'))
            } else {
                throw $jcaughtN66901
            }
        }
        return $null
    }
}


