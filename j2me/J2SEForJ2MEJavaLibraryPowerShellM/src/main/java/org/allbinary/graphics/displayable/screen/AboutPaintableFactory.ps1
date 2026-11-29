# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen

class AboutPaintableFactory : JObject {
    [object] $paintableArray = $null
    static [object] $instance = $null

    static AboutPaintableFactory() {
        [AboutPaintableFactory]::instance = [AboutPaintableFactory]::new().jinit_AboutPaintableFactory_0()
    }

    [void] initFields_AboutPaintableFactory() {
        $this.paintableArray = [object[]]@(,([NullPaintable]::getInstance_0()))
    }
    static [object] getInstance_0() {
        return [AboutPaintableFactory]::instance
        return $null
    }
    [object] jinit_AboutPaintableFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AboutPaintableFactory()
        $INFO = [object[]]@('Built with the', 'AllBinary Platform', [StringUtil]::getInstance_0().EMPTY_STRING, 'Comments or Questions:', 'support@allbinary.com')
        $DEVELOPERS = [object[]]@('Developed By:', 'Travis Berthelot')
        $this.paintableArray = [AboutPaintable]::getInstance_2($INFO, $DEVELOPERS).getPaintableArrayInstance_0()
        return $this
    }
}


