# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

class MediaDataFactory : JObject {
    [object] $AVI = $null
    [object] $BMP = $null
    [object] $CEL = $null
    [object] $FITS = $null
    [object] $FLI = $null
    [object] $GBR = $null
    [object] $GIF = $null
    [object] $GIH = $null
    [object] $JPG = $null
    [object] $PIX = $null
    [object] $PNG = $null
    [object] $PNM = $null
    [object] $PSD = $null
    [object] $PSP = $null
    [object] $PS = $null
    [object] $SGI = $null
    [object] $SWF = $null
    [object] $TGA = $null
    [object] $TIFF = $null
    [object] $WMF = $null
    static [object] $instance = $null

    static MediaDataFactory() {
        [MediaDataFactory]::instance = [MediaDataFactory]::new().jinit_MediaDataFactory_0()
    }

    [void] initFields_MediaDataFactory() {
        $this.AVI = [MediaData]::new().jinit_MediaData_1('avi')
        $this.BMP = [MediaData]::new().jinit_MediaData_1('bmp')
        $this.CEL = [MediaData]::new().jinit_MediaData_1('cel')
        $this.FITS = [MediaData]::new().jinit_MediaData_1('fits')
        $this.FLI = [MediaData]::new().jinit_MediaData_1('fli')
        $this.GBR = [MediaData]::new().jinit_MediaData_1('gbr')
        $this.GIF = [MediaData]::new().jinit_MediaData_1('gif')
        $this.GIH = [MediaData]::new().jinit_MediaData_1('gih')
        $this.JPG = [MediaData]::new().jinit_MediaData_1('jpg')
        $this.PIX = [MediaData]::new().jinit_MediaData_1('pix')
        $this.PNG = [MediaData]::new().jinit_MediaData_1('png')
        $this.PNM = [MediaData]::new().jinit_MediaData_1('pnm')
        $this.PSD = [MediaData]::new().jinit_MediaData_1('psd')
        $this.PSP = [MediaData]::new().jinit_MediaData_1('psp')
        $this.PS = [MediaData]::new().jinit_MediaData_1('ps')
        $this.SGI = [MediaData]::new().jinit_MediaData_1('SGI')
        $this.SWF = [MediaData]::new().jinit_MediaData_1('swf')
        $this.TGA = [MediaData]::new().jinit_MediaData_1('tga')
        $this.TIFF = [MediaData]::new().jinit_MediaData_1('tiff')
        $this.WMF = [MediaData]::new().jinit_MediaData_1('wmf')
    }

    [object] jinit_MediaDataFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_MediaDataFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [MediaDataFactory]::instance
        return $null
    }
}


