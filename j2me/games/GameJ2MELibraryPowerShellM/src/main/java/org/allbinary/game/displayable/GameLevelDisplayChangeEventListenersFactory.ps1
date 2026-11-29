# Generated Code Do Not Modify
# package org.allbinary.game.displayable

class GameLevelDisplayChangeEventListenersFactory : JObject {
    [object] $list = $null
    static [object] $instance = $null

    static GameLevelDisplayChangeEventListenersFactory() {
        [GameLevelDisplayChangeEventListenersFactory]::instance = [GameLevelDisplayChangeEventListenersFactory]::new().jinit_GameLevelDisplayChangeEventListenersFactory_0()
    }

    [void] initFields_GameLevelDisplayChangeEventListenersFactory() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_GameLevelDisplayChangeEventListenersFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameLevelDisplayChangeEventListenersFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [GameLevelDisplayChangeEventListenersFactory]::instance
        return $null
    }
    [void] add_1($displayChangeEventListener) {
        $this.list.add_1($displayChangeEventListener)
        [DisplayChangeEventHandler]::getInstance_0().addListenerInterface_1($displayChangeEventListener)
    }
    [void] clear_0() {
        $displayChangeEventHandler = [DisplayChangeEventHandler]::getInstance_0()
        $displayChangeEventListener = $null
        $index = $this.list.size_0()
        for (; ((--$index) -ge 0); ) {
            $displayChangeEventListener = $this.list.objectArray[$index]
            $displayChangeEventHandler.removeListener_1($displayChangeEventListener)
        }
        $this.list.clear_0()
    }
}


