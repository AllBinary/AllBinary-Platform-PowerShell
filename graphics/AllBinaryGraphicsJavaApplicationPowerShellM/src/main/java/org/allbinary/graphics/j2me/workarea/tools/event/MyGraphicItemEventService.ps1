# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools.event

class MyGraphicItemEventService : JObject {
    static [object] $listenerList = $null
    static [object] $DELETE = 'delete'
    static [object] $DESELECT = 'deselect'
    static [object] $SELECT = 'select'
    static [object] $DUPLICATE = 'duplicate'
    static [object] $ROTATE = 'rotate'

    static MyGraphicItemEventService() {
        [MyGraphicItemEventService]::listenerList = [EventListenerList]::new().jinit_EventListenerList_0()
    }

    [void] initFields_MyGraphicItemEventService() {
    }
    [object] jinit_MyGraphicItemEventService_0() {
        $this.jinit_JObject_0()
        $this.initFields_MyGraphicItemEventService()
        return $this
    }
    static [void] addListener_1($listener) {
        [MyGraphicItemEventService]::listenerList.add_2(([JR]::getClass($listener)), $listener)
    }
    static [void] removeListener_1($listener) {
        [MyGraphicItemEventService]::listenerList.remove_2(([JR]::getClass($listener)), $listener)
    }
    static [void] fire_1($evt) {
        $listeners = [MyGraphicItemEventService]::listenerList.getListenerList_0()
        $i = 0
        for (; ($i -lt $listeners.Length); $i = [JR]::i32($i + 2)) {
            if (([JR]::eq($listeners[$i], [JR]::getClass($listeners[[JR]::i32($i + 1)])))) {
                if (($evt.getCommand_0().compareTo_1([MyGraphicItemEventService]::SELECT) -eq 0)) {
                    ($listeners[[JR]::i32($i + 1)]).highlight_1($evt)
                } elseif (($evt.getCommand_0().compareTo_1([MyGraphicItemEventService]::DESELECT) -eq 0)) {
                    ($listeners[[JR]::i32($i + 1)]).deselect_1($evt)
                } elseif (($evt.getCommand_0().compareTo_1([MyGraphicItemEventService]::DELETE) -eq 0)) {
                    ($listeners[[JR]::i32($i + 1)]).delete_1($evt)
                } elseif (($evt.getCommand_0().compareTo_1([MyGraphicItemEventService]::DUPLICATE) -eq 0)) {
                    ($listeners[[JR]::i32($i + 1)]).duplicate_1($evt)
                } elseif (($evt.getCommand_0().compareTo_1([MyGraphicItemEventService]::ROTATE) -eq 0)) {
                    ($listeners[[JR]::i32($i + 1)]).rotate_1($evt)
                }
            }
        }
    }
}


