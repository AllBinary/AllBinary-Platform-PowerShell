# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools.event

class MyGraphicItemEvent : EventObject {

    [void] initFields_MyGraphicItemEvent() {
    }
    [object] jinit_MyGraphicItemEvent_1($source) {
        $this.jinit_EventObject_1($source)
        $this.initFields_MyGraphicItemEvent()
        return $this
    }
    [object] getSource_0() {
        return ([EventObject]$this).getSource_0()
        return $null
    }
    [object] toString_0() {
        return ([EventObject]$this).toString_0()
        return $null
    }
    [object] getCommand_0() {
        $myEventSource = $this.getSource_0()
        return $myEventSource.getCommand_0()
        return $null
    }
    [object] getTreeNode_0() {
        $myEventSource = $this.getSource_0()
        return $myEventSource.getTreeNode_0()
        return $null
    }
    [object] getAngle_0() {
        $myEventSource = $this.getSource_0()
        return $myEventSource.getAngle_0()
        return $null
    }
}


