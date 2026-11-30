# Generated Code Do Not Modify
# package org.allbinary.configuration

class ApplicationConfiguration : JObject {
    [object] $logUtil = $null
    [object] $fullscreen = $false
    [object] $showTitleBar = $false
    [object] $progressBarView = $false
    static [object] $instance = $null

    static ApplicationConfiguration() {
        [ApplicationConfiguration]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_ApplicationConfiguration() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.fullscreen = $true
        $this.showTitleBar = $false
        $this.progressBarView = $false
    }
    static [object] getInstance_0() {
        if (([JR]::eq([ApplicationConfiguration]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [ApplicationConfiguration]::instance = [ApplicationConfiguration]::new().jinit_ApplicationConfiguration_0()
        }
        return [ApplicationConfiguration]::instance
        return $null
    }
    [object] jinit_ApplicationConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_ApplicationConfiguration()
        try {
            $this.read_0()
        } catch {
            $jcaughtN67253 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67253, [Exception])) {
                $e = $jcaughtN67253
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN67253
            }
        }
        return $this
    }
    [void] read_0() {
        $this.setFullscreen_1($true)
        $this.setProgressBarView_1($false)
        $this.setShowTitleBar_1($false)
        $this.logUtil.putF_3(('Read Configuration: ' + $this.toString_0()), $this, 'read')
    }
    [void] write_0() {
    }
    [void] update_1($gameFeature) {
        if (([JR]::eq($gameFeature, [MainFeatureFactory]::getInstance_0().FULL_SCREEN))) {
            $features = [Features]::getInstance_0()
            if ($features.isFeature_1($gameFeature)) {
                if ((-not $this.isFullscreen_0())) {
                    $this.setFullscreen_1($true)
                    $this.write_0()
                }
            } else {
                if ($this.isFullscreen_0()) {
                    $this.setFullscreen_1($false)
                    $this.write_0()
                }
            }
        }
    }
    [void] setFullscreen_1($fullscreen_l) {
        $this.fullscreen = $fullscreen_l
    }
    [object] isFullscreen_0() {
        return $this.fullscreen
        return $null
    }
    [void] setShowTitleBar_1($showTitleBar_l) {
        $this.showTitleBar = $showTitleBar_l
    }
    [object] isShowTitleBar_0() {
        return $this.showTitleBar
        return $null
    }
    [void] setProgressBarView_1($progressBarView_l) {
        $this.progressBarView = $progressBarView_l
    }
    [object] isProgressBarView_0() {
        return $this.progressBarView
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('isFullscreen: ')
        $stringBuffer.appendboolean_1($this.isFullscreen_0())
        $stringBuffer.append_1(' isProgressBarView: ')
        $stringBuffer.appendboolean_1($this.isProgressBarView_0())
        $stringBuffer.append_1(' isShowTitleBar: ')
        $stringBuffer.appendboolean_1($this.isShowTitleBar_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


