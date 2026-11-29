# Generated Code Do Not Modify
# package org.allbinary.image.gui

class ImageJPanel : JPanel {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $canvasStrings = $null
    [object] $isDrawn = $false
    [object] $bufferedImage = $null

    [void] initFields_ImageJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.canvasStrings = [CanvasStrings]::getInstance_0()
        $this.isDrawn = $false
    }
    [object] jinit_ImageJPanel_1($bufferedImage_l) {
        $this.jinit_JPanel_0()
        $this.initFields_ImageJPanel()
        $this.initComponents_0()
        $this.bufferedImage = $bufferedImage_l
        $this.setSize_2($this.bufferedImage.getWidth_1($null), $this.bufferedImage.getHeight_1($null))
        return $this
    }
    [void] paint_1($graphics) {
        if ((-not $this.isDrawn)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.canvasStrings.PAINT)
            $graphics.drawImage_6($this.bufferedImage, 0, 0, $this.bufferedImage.getWidth_1($null), $this.bufferedImage.getHeight_1($null), $null)
            $this.isDrawn = $true
        }
    }
    [void] initComponents_0() {
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 400, [JShort]::MAX_VALUE))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 300, [JShort]::MAX_VALUE))
    }
}


