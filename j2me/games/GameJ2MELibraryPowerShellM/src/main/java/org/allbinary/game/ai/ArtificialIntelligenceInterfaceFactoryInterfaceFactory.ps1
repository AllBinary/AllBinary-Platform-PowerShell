# Generated Code Do Not Modify
# package org.allbinary.game.ai

class ArtificialIntelligenceInterfaceFactoryInterfaceFactory : JObject {
    [object] $list = $null
    static [object] $SINGLETON = $null

    static ArtificialIntelligenceInterfaceFactoryInterfaceFactory() {
        [ArtificialIntelligenceInterfaceFactoryInterfaceFactory]::SINGLETON = [ArtificialIntelligenceInterfaceFactoryInterfaceFactory]::new().jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_0()
    }

    [void] initFields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory() {
        $this.list = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
    }

    [object] jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory()
        return $this
    }
    [void] clear_0() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [ArtificialIntelligenceInterfaceFactoryInterfaceFactory]::SINGLETON
        return $null
    }
    [object] getInstanceFromCollection_1($hashtable) {
        $typeInteger = $hashtable.get_1([BasicAI]::ID)
        $type = $typeInteger.intValue_0()
        $artificialIntelligenceInterfaceFactoryInterface = $this.list.objectArray[[JR]::i32($type - 1)]
        return $artificialIntelligenceInterfaceFactoryInterface
        return $null
    }
    [void] add_1($artificialIntelligenceInterfaceFactoryInterface) {
        $this.list.add_1($artificialIntelligenceInterfaceFactoryInterface)
    }
}


