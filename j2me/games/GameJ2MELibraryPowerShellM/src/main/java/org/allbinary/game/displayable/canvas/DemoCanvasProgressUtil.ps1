# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class DemoCanvasProgressUtil : JObject {

    [void] initFields_DemoCanvasProgressUtil() {
    }

    [object] jinit_DemoCanvasProgressUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_DemoCanvasProgressUtil()
        return $this
    }
    static [void] showProgress_1($demoCanvas) {
        [DemoCanvasProgressUtil]::showProgressOptionallyInTheBackground_2($demoCanvas, $false)
    }
    static [void] showProgressOptionallyInTheBackground_2($demoCanvas, $background) {
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $progressCanvas.startBackground_1($background)
        $paintableArray = [object[]]::new(2)
        $paintableArray[0] = $progressCanvas
        $paintableArray[1] = $demoCanvas.getDefaultPaintableInterface_0()
        $demoCanvas.setDefaultPaintableInterface_1([PaintableComposite]::new().jinit_PaintableComposite_1($paintableArray))
        $demoCanvas.setPaintableInterface_1($demoCanvas.getDefaultPaintableInterface_0())
    }
}


