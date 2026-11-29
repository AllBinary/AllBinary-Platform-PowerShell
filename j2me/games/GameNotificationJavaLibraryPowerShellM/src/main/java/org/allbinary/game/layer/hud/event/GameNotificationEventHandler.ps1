# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.event

class GameNotificationEventHandler : BasicEventHandler {
    [object] $enabled = $false
    static [object] $instance = $null

    static GameNotificationEventHandler() {
        [GameNotificationEventHandler]::instance = [GameNotificationEventHandler]::new().jinit_GameNotificationEventHandler_0()
    }

    [void] initFields_GameNotificationEventHandler() {
        $this.enabled = $true
    }
    [object] jinit_GameNotificationEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_GameNotificationEventHandler()
        return $this
    }
    [void] removeAllListeners_0() {
        $eventListenerInterface = [NullEventListener]::NULL_EVENT_LISTENER
        $list = $this.eventListenerInterfaceList
        if (($list.size_0() -gt 0)) {
            $eventListenerInterface = $list.objectArray[0]
        }
        ([BasicEventHandler]$this).removeAllListeners_0()
        if ((-not [JR]::eq($eventListenerInterface, [NullEventListener]::NULL_EVENT_LISTENER))) {
            $this.addListenerInterface_1($eventListenerInterface)
        }
    }
    static [object] getInstance_0() {
        return [GameNotificationEventHandler]::instance
        return $null
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        if ((-not $this.enabled)) {
            return
        }
        $gameNotificationListenerInterface = $eventListenerInterface
        $gameNotificationListenerInterface.onGameNotificationEvent_1($eventObject)
    }
}


