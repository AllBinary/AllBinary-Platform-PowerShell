# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools.event

class MyGraphicItemEventSource : JObject {
    [object] $command = $null
    [object] $treeNode = $null
    [object] $angle = 0.0

    [void] initFields_MyGraphicItemEventSource() {
        $this.angle = 0.0
    }
    [object] jinit_MyGraphicItemEventSource_2($command_l, $treeNode_l) {
        $this.jinit_JObject_0()
        $this.initFields_MyGraphicItemEventSource()
        $this.command = $command_l
        $this.treeNode = $treeNode_l
        return $this
    }
    [object] jinit_MyGraphicItemEventSource_3($command_l, $angle_l, $treeNode_l) {
        $this.jinit_JObject_0()
        $this.initFields_MyGraphicItemEventSource()
        $this.command = $command_l
        $this.treeNode = $treeNode_l
        $this.setAngle_1($angle_l)
        return $this
    }
    [object] getCommand_0() {
        return $this.command
        return $null
    }
    [object] getTreeNode_0() {
        return $this.treeNode
        return $null
    }
    [object] getAngle_0() {
        return $this.angle
        return $null
    }
    [void] setAngle_1($angle_l) {
        $this.angle = $angle_l
    }
}


