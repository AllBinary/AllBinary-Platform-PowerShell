# Generated Code Do Not Modify
# package org.allbinary.game.displayable

class RepaintBehavior : JObject {
    [object] $logUtil = $null
    [object] $NAME = $null
    static [object] $instance = $null

    static RepaintBehavior() {
        [RepaintBehavior]::instance = [RepaintBehavior]::new().jinit_RepaintBehavior_0()
    }

    [void] initFields_RepaintBehavior() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.NAME = 'RepaintBehavior'
    }

    [object] jinit_RepaintBehavior_0() {
        $this.jinit_JObject_0()
        $this.initFields_RepaintBehavior()
        return $this
    }
    static [object] getInstance_0() {
        return [RepaintBehavior]::instance
        return $null
    }
    [void] repaint_1($canvas) {
    }
    [void] onChangeRepaint_1($canvas) {
        $features = [Features]::getInstance_0()
        $openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
        if ($features.isFeature_1($openGLFeatureFactory.OPENGL)) {
            [DisplayInfoSingleton]::getInstance_0().process_0()
        } else {
            $thread = [Thread]::new().jinit_Thread_2([RepaintRunnable]::new().jinit_RepaintRunnable_1($canvas), $this.NAME)
            $thread.start_0()
        }
    }
}


