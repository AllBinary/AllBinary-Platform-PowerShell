# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas.event

class MyCanvasEventService : JObject {
    static [object] $listenerList = $null
    static [object] $DELETE = 'delete'
    static [object] $DUPLICATE = 'duplicate'
    static [object] $SELECT = 'select'
    static [object] $ROTATE = 'rotate'
    static [object] $EXPLODE = 'explode'
    static [object] $AUTOEXPLODE = 'autoExplode'
    static [object] $CENTER = 'center'

    static MyCanvasEventService() {
        [MyCanvasEventService]::listenerList = [EventListenerList]::new().jinit_EventListenerList_0()
    }

    [void] initFields_MyCanvasEventService() {
    }
    [object] jinit_MyCanvasEventService_0() {
        $this.jinit_JObject_0()
        $this.initFields_MyCanvasEventService()
        return $this
    }
    static [void] addListener_1($listener) {
        [MyCanvasEventService]::listenerList.add_2(([JR]::getClass($listener)), $listener)
    }
    static [void] removeListener_1($listener) {
        [MyCanvasEventService]::listenerList.remove_2(([JR]::getClass($listener)), $listener)
    }
    static [void] fire_1($evt) {
        $listeners = [MyCanvasEventService]::listenerList.getListenerList_0()
        $i = 0
        for (; ($i -lt $listeners.Length); $i = [JR]::i32($i + 2)) {
            if (([JR]::eq($listeners[$i], [JR]::getClass($listeners[[JR]::i32($i + 1)])))) {
                if (($evt.getCommand_0().compareTo_1([MyCanvasEventService]::DELETE) -eq 0)) {
                    ($listeners[[JR]::i32($i + 1)]).delete_1($evt)
                } elseif (($evt.getCommand_0().compareTo_1([MyCanvasEventService]::DUPLICATE) -eq 0)) {
                    ($listeners[[JR]::i32($i + 1)]).duplicate_1($evt)
                } elseif (($evt.getCommand_0().compareTo_1([MyCanvasEventService]::SELECT) -eq 0)) {
                    ($listeners[[JR]::i32($i + 1)]).select_1($evt)
                } elseif (($evt.getCommand_0().compareTo_1([MyCanvasEventService]::ROTATE) -eq 0)) {
                    ($listeners[[JR]::i32($i + 1)]).rotate_1($evt)
                } elseif (($evt.getCommand_0().compareTo_1([MyCanvasEventService]::EXPLODE) -eq 0)) {
                    ($listeners[[JR]::i32($i + 1)]).explode_1($evt)
                } elseif (($evt.getCommand_0().compareTo_1([MyCanvasEventService]::AUTOEXPLODE) -eq 0)) {
                    ($listeners[[JR]::i32($i + 1)]).autoExplode_1($evt)
                } elseif (($evt.getCommand_0().compareTo_1([MyCanvasEventService]::CENTER) -eq 0)) {
                    ($listeners[[JR]::i32($i + 1)]).center_1($evt)
                }
            }
        }
    }
}


