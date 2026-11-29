# Generated Code Do Not Modify
# package org.allbinary.business.time.modified

class TimeLastModifiedView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $timeLastModified = $null

    [void] initFields_TimeLastModifiedView() {
    }
    [object] jinit_TimeLastModifiedView_1([object]$timeLastModified_l) {
        $this.jinit_JObject_0()
        $this.initFields_TimeLastModifiedView()
        $this.setTimeLastModified_1($timeLastModified_l)
        return $this
    }
    [object] jinit_TimeLastModifiedView_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_TimeLastModifiedView()
        $this.setTimeLastModified_1([TimeLastModified]::new().jinit_TimeLastModified_1([DomNodeHelper]::getTextNodeValue_1($node)))
        return $this
    }
    [object] toXmlNode_1($document) {
        return [ModDomHelper]::createTextNode_3($document, [EntryData]::getInstance_0().TIMECREATED, $this.getTimeLastModified_0().toString_0())
        return $null
    }
    [object] getTimeLastModified_0() {
        return $this.timeLastModified
        return $null
    }
    [void] setTimeLastModified_1($timeLastModified_l) {
        $this.timeLastModified = $timeLastModified_l
    }
}


