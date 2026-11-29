# Generated Code Do Not Modify
# package org.allbinary.business.time.created

class TimeCreatedView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $timeCreated = $null

    [void] initFields_TimeCreatedView() {
    }
    [object] jinit_TimeCreatedView_1([object]$timeCreated_l) {
        $this.jinit_JObject_0()
        $this.initFields_TimeCreatedView()
        $this.setTimeCreated_1($timeCreated_l)
        return $this
    }
    [object] jinit_TimeCreatedView_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_TimeCreatedView()
        $this.setTimeCreated_1([TimeCreated]::new().jinit_TimeCreated_1([DomNodeHelper]::getTextNodeValue_1($node)))
        return $this
    }
    [object] toXmlNode_1($document) {
        return [ModDomHelper]::createTextNode_3($document, [EntryData]::getInstance_0().TIMECREATED, $this.getTimeCreated_0().toString_0())
        return $null
    }
    [object] getTimeCreated_0() {
        return $this.timeCreated
        return $null
    }
    [void] setTimeCreated_1($timeCreated_l) {
        $this.timeCreated = $timeCreated_l
    }
}


