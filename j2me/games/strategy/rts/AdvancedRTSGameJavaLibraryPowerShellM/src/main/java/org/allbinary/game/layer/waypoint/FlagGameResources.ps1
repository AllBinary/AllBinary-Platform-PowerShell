# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class FlagGameResources : BasicGameResources {
    [object] $NAME = $null
    [object] $RESOURCE_ICON_ANIMATION = $null
    [object] $RESOURCE_ICON_BUILD = $null
    [object] $RESOURCE_ICON = $null
    [object] $ICON_SIZE = $null
    static [object] $ICON = '_icon'
    static [object] $BUILD = '_build'
    static [object] $DESTROY = '_destroy'
    static [object] $ICON_BUILD = $null

    static FlagGameResources() {
        [FlagGameResources]::ICON_BUILD = ('_icon' + [FlagGameResources]::BUILD)
    }

    [void] initFields_FlagGameResources() {
        $this.NAME = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.RESOURCE_ICON_ANIMATION = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.RESOURCE_ICON_BUILD = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.RESOURCE_ICON = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.ICON_SIZE = '_64_by_64.png'
    }
    [object] jinit_FlagGameResources_0() {
        $this.jinit_BasicGameResources_0()
        $this.initFields_FlagGameResources()
        return $this
    }
    [void] append_2($ROOT, $sizeString) {
        ([BasicGameResources]$this).append_2($ROOT, $sizeString)
        $string = [GameGraphicsResourceUtil]::getInstance_0().getName_0()
        [BasicGameResources]::stringBuffer.delete_2(0, [BasicGameResources]::stringBuffer.length_0())
        [BasicGameResources]::stringBuffer.append_1($ROOT)
        [BasicGameResources]::stringBuffer.append_1([FlagGameResources]::DESTROY)
        [BasicGameResources]::stringBuffer.append_1($string)
        [BasicGameResources]::stringBuffer.append_1($sizeString)
        $this.RESOURCE_DESTROY = [BasicGameResources]::stringBuffer.toString_0()
        [BasicGameResources]::stringBuffer.delete_2(0, [BasicGameResources]::stringBuffer.length_0())
        [BasicGameResources]::stringBuffer.append_1([FlagGameResources]::ICON)
        [BasicGameResources]::stringBuffer.append_1($ROOT)
        $this.RESOURCE_ICON_ANIMATION = [BasicGameResources]::stringBuffer.toString_0()
        [BasicGameResources]::stringBuffer.delete_2(0, [BasicGameResources]::stringBuffer.length_0())
        [BasicGameResources]::stringBuffer.append_1($ROOT)
        [BasicGameResources]::stringBuffer.append_1([FlagGameResources]::ICON)
        [BasicGameResources]::stringBuffer.append_1($string)
        [BasicGameResources]::stringBuffer.append_1($this.ICON_SIZE)
        $this.RESOURCE_ICON = [BasicGameResources]::stringBuffer.toString_0()
        [BasicGameResources]::stringBuffer.delete_2(0, [BasicGameResources]::stringBuffer.length_0())
        [BasicGameResources]::stringBuffer.append_1($ROOT)
        [BasicGameResources]::stringBuffer.append_1([FlagGameResources]::ICON_BUILD)
        [BasicGameResources]::stringBuffer.append_1($string)
        [BasicGameResources]::stringBuffer.append_1($this.ICON_SIZE)
        $this.RESOURCE_ICON_BUILD = [BasicGameResources]::stringBuffer.toString_0()
    }
}


