# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class OverlayPaintable : InitUpdatePaintable {
    [object] $logUtil = $null

    [void] initFields_OverlayPaintable() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OverlayPaintable_0() {
        $this.jinit_InitUpdatePaintable_0()
        $this.initFields_OverlayPaintable()
        return $this
    }
    [void] update_0() {
        try {
        } catch {
            $jcaughtN66900 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66900, [Exception])) {
                $e = $jcaughtN66900
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.UPDATE, $e)
            } else {
                throw $jcaughtN66900
            }
        }
    }
    [void] paint_1($graphics) {
    }
}


