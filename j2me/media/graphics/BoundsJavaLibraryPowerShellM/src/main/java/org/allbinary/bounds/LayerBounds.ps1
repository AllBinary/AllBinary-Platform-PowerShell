# Generated Code Do Not Modify
# package org.allbinary.bounds

class LayerBounds : JObject {
    static [string] $jinterfaces = ' BoundsChangeEventListener '
    [object] $logUtil = $null
    [object] $rectangle = $null

    [void] initFields_LayerBounds() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_LayerBounds_1($rectangle_l) {
        $this.jinit_JObject_0()
        $this.initFields_LayerBounds()
        $this.rectangle = $rectangle_l
        return $this
    }
    [object] getRectangleP_0() {
        return $this.rectangle
        return $null
    }
    [void] visit_1($boundsVisitorInterface) {
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onBoundsChangeEvent_1($boundsChangeEvent) {
        $this.rectangle = $boundsChangeEvent.getRectangle_0()
    }
}


