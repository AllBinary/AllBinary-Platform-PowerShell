# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy.event

class DestroyedEventHandler : BasicEventHandler {
    [object] $list = $null
    static [object] $instance = $null

    static DestroyedEventHandler() {
        [DestroyedEventHandler]::instance = [DestroyedEventHandler]::new().jinit_DestroyedEventHandler_0()
    }

    [void] initFields_DestroyedEventHandler() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [DestroyedEventHandler]::instance
        return $null
    }
    [object] jinit_DestroyedEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_DestroyedEventHandler()
        return $this
    }
    [void] addListener_1($collidableDestroyableDamageableLayer) {
        if ((-not $this.list.contains_1($collidableDestroyableDamageableLayer))) {
            $this.list.add_1($collidableDestroyableDamageableLayer)
        }
    }
    [void] removeAllListeners_0() {
        $this.list.clear_0()
        ([BasicEventHandler]$this).removeAllListeners_0()
    }
    [void] removeListener_1($eventListenerInterface) {
        $this.list.remove_1($eventListenerInterface)
        ([BasicEventHandler]$this).removeListener_1($eventListenerInterface)
    }
    [void] fireEvent_1($eventObject) {
        $index = $this.list.size_0()
        for (; ((--$index) -ge 0); ) {
            try {
                $collidableDestroyableDamageableLayer = $this.list.objectArray[$index]
                $collidableDestroyableDamageableLayer.onDestroyed_1($eventObject)
            } catch {
                $jcaughtN72322 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN72322, [Exception])) {
                    $e = $jcaughtN72322
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN72322
                }
            }
        }
        ([BasicEventHandler]$this).fireEvent_1($eventObject)
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $destroyedEventListenerInterface = $eventListenerInterface
        $destroyedEventListenerInterface.onDestroyed_1($eventObject)
    }
}


