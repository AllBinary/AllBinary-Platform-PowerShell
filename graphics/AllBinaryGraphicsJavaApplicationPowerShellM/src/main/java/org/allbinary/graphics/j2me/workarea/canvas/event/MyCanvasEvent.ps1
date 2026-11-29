# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas.event

class MyCanvasEvent : EventObject {

    [void] initFields_MyCanvasEvent() {
    }
    [object] jinit_MyCanvasEvent_1($source) {
        $this.jinit_EventObject_1($source)
        $this.initFields_MyCanvasEvent()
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


