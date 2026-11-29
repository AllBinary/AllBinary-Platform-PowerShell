# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class WaypointRunnableSelectedLogHelper : WaypointRunnableLogHelper {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    static [object] $instanceC = $null

    static WaypointRunnableSelectedLogHelper() {
        [WaypointRunnableSelectedLogHelper]::instanceC = [WaypointRunnableSelectedLogHelper]::new().jinit_WaypointRunnableSelectedLogHelper_0()
    }

    [void] initFields_WaypointRunnableSelectedLogHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_WaypointRunnableSelectedLogHelper_0() {
        $this.jinit_WaypointRunnableLogHelper_0()
        $this.initFields_WaypointRunnableSelectedLogHelper()
        return $this
    }
    static [object] getInstance_0() {
        return [WaypointRunnableSelectedLogHelper]::instanceC
        return $null
    }
    [void] start_1($pathFindingLayerInterface) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1($this.commonStrings.START_RUNNABLE).toString_0(), $this, $this.commonStrings.RUN)
    }
    [void] end_1($pathFindingLayerInterface) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1($this.commonStrings.END_RUNNABLE).toString_0(), $this, $this.commonStrings.RUN)
    }
}


