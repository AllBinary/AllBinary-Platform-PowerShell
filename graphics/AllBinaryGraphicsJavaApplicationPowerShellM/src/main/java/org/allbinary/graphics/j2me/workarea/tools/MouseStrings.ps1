# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools

class MouseStrings : JObject {
    [object] $MOUSE_PRESSED = $null
    [object] $MOUSE_RELEASED = $null
    [object] $MOUSE_CLICKED = $null
    [object] $MOUSE_DRAGGED = $null
    [object] $MOUSE_MOVED = $null
    [object] $MOUSE_PRESSED_LABEL = $null
    [object] $MOUSE_RELEASED_LABEL = $null
    [object] $MOUSE_CLICKED_LABEL = $null
    [object] $MOUSE_DRAGGED_LABEL = $null
    [object] $MOUSE_MOVED_LABEL = $null
    static [object] $instance = $null

    static MouseStrings() {
        [MouseStrings]::instance = [MouseStrings]::new().jinit_MouseStrings_0()
    }

    [void] initFields_MouseStrings() {
        $this.MOUSE_PRESSED = 'mousePressed'
        $this.MOUSE_RELEASED = 'mouseReleased'
        $this.MOUSE_CLICKED = 'mouseClicked'
        $this.MOUSE_DRAGGED = 'mouseDragged'
        $this.MOUSE_MOVED = 'mouseMoved'
        $this.MOUSE_PRESSED_LABEL = ('MousePressed' + [CommonSeps]::getInstance_0().COLON_SEP)
        $this.MOUSE_RELEASED_LABEL = ('MouseReleased' + [CommonSeps]::getInstance_0().COLON_SEP)
        $this.MOUSE_CLICKED_LABEL = ('MouseClicked' + [CommonSeps]::getInstance_0().COLON_SEP)
        $this.MOUSE_DRAGGED_LABEL = ('MouseDragged' + [CommonSeps]::getInstance_0().COLON_SEP)
        $this.MOUSE_MOVED_LABEL = ('MouseMoved' + [CommonSeps]::getInstance_0().COLON_SEP)
    }

    [object] jinit_MouseStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_MouseStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [MouseStrings]::instance
        return $null
    }
}


