# Generated Code Do Not Modify
# package org.allbinary.logic.java.help

class JavaHelpSetNotifier : JObject {
    static [object] $vector = $null

    static JavaHelpSetNotifier() {
        [JavaHelpSetNotifier]::vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [void] initFields_JavaHelpSetNotifier() {
    }
    [object] jinit_JavaHelpSetNotifier_0() {
        $this.jinit_JObject_0()
        $this.initFields_JavaHelpSetNotifier()
        return $this
    }
    static [object] get_0() {
        return [JavaHelpSetNotifier]::vector
        return $null
    }
    static [object] isNotified_1($helpSet) {
        $isNotified = $false
        $url = $helpSet.getHelpSetURL_0()
        $size = [JavaHelpSetNotifier]::vector.size_0()
        $urlArray = [JavaHelpSetNotifier]::vector.toArray_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $nextURL = $urlArray[$i]
            if (($url.toString_0().compareTo_1($nextURL.toString_0()) -eq 0)) {
                $isNotified = $true
            }
        }
        [JavaHelpSetNotifier]::vector.add_1($url)
        return $isNotified
        return $null
    }
}


