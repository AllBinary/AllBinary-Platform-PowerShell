# Generated Code Do Not Modify
# package org.allbinary.game.resource

class ResourceLoadingLevelFactory : JObject {
    [object] $LOAD_EARLY = $null
    [object] $LOAD_TOUCH = $null
    [object] $LOAD_GAME = $null
    [object] $LEVEL = $null
    [object] $MAX_LEVEL = $null
    [object] $LOAD_ALL = $null
    [object] $RESOURCE_LOADING_LEVEL_ARRAY = $null
    static [object] $instance = $null

    static ResourceLoadingLevelFactory() {
        [ResourceLoadingLevelFactory]::instance = [ResourceLoadingLevelFactory]::new().jinit_ResourceLoadingLevelFactory_0()
    }

    [void] initFields_ResourceLoadingLevelFactory() {
        $this.LOAD_EARLY = [ResourceLoadingLevel]::new().jinit_ResourceLoadingLevel_2('Load Early', [JInteger]::MAX_VALUE)
        $this.LOAD_TOUCH = [ResourceLoadingLevel]::new().jinit_ResourceLoadingLevel_2('Load Touch', [JR]::i32([JInteger]::MAX_VALUE - 1))
        $this.LOAD_GAME = [ResourceLoadingLevel]::new().jinit_ResourceLoadingLevel_2('Load Game', [JR]::i32([JInteger]::MAX_VALUE - 2))
        $this.LEVEL = [ResourceLoadingLevel]::new().jinit_ResourceLoadingLevel_2('Level', [JR]::i32([JInteger]::MAX_VALUE - 99))
        $this.MAX_LEVEL = [ResourceLoadingLevel]::new().jinit_ResourceLoadingLevel_2('Max Level', [JR]::i32([JInteger]::MAX_VALUE - 100))
        $this.LOAD_ALL = [ResourceLoadingLevel]::new().jinit_ResourceLoadingLevel_2('Load All', [JR]::i32(-1))
        $this.RESOURCE_LOADING_LEVEL_ARRAY = [object[]]@($this.LOAD_ALL, $this.MAX_LEVEL, $this.LEVEL, $this.LOAD_GAME, $this.LOAD_TOUCH, $this.LOAD_EARLY)
    }

    [object] jinit_ResourceLoadingLevelFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ResourceLoadingLevelFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ResourceLoadingLevelFactory]::instance
        return $null
    }
    [object] getLevelString_1($level_l) {
        $index = 0
        for (; ($index -lt $this.RESOURCE_LOADING_LEVEL_ARRAY.Length); $index++) {
            if (($level_l -eq $this.RESOURCE_LOADING_LEVEL_ARRAY[$index].getLevel_0())) {
                return $this.RESOURCE_LOADING_LEVEL_ARRAY[$index].getName_0()
            }
        }
        return [JInteger]::toString_1($level_l)
        return $null
    }
}


