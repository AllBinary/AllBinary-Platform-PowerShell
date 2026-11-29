# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress

class ProgressCanvasFactory : JObject {
    static [object] $PROGRESS_FORM_SCREEN = $null

    static ProgressCanvasFactory() {
        [ProgressCanvasFactory]::PROGRESS_FORM_SCREEN = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_ProgressCanvasFactory() {
    }

    [object] jinit_ProgressCanvasFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ProgressCanvasFactory()
        return $this
    }
    static [object] getInstance_0() {
        if (([JR]::eq([ProgressCanvasFactory]::PROGRESS_FORM_SCREEN, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [ProgressCanvasFactory]::PROGRESS_FORM_SCREEN = [AndroidBasicTitleProgressBar]::new().jinit_AndroidBasicTitleProgressBar_3([StringUtil]::getInstance_0().EMPTY_STRING, [BasicColorFactory]::getInstance_0().BLACK, [BasicColorFactory]::getInstance_0().WHITE)
        }
        return [ProgressCanvasFactory]::PROGRESS_FORM_SCREEN
        return $null
    }
    static [object] getLazyInstance_0() {
        return [NullPaintable]::getInstance_0()
        return $null
    }
}


