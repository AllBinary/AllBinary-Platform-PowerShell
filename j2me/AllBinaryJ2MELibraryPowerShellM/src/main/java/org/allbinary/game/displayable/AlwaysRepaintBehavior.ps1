# Generated Code Do Not Modify
# package org.allbinary.game.displayable

class AlwaysRepaintBehavior : RepaintBehavior {
    [object] $NAME = $null
    static [object] $instanceC = $null

    static AlwaysRepaintBehavior() {
        [AlwaysRepaintBehavior]::instanceC = [AlwaysRepaintBehavior]::new().jinit_AlwaysRepaintBehavior_0()
    }

    [void] initFields_AlwaysRepaintBehavior() {
        $this.NAME = 'AlwaysRepaintBehavior'
    }

    [object] jinit_AlwaysRepaintBehavior_0() {
        $this.jinit_RepaintBehavior_0()
        $this.initFields_AlwaysRepaintBehavior()
        return $this
    }
    static [object] getInstance_0() {
        return [AlwaysRepaintBehavior]::instanceC
        return $null
    }
    [void] repaint_1($canvas) {
        $features = [Features]::getInstance_0()
        $openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
        if ($features.isFeature_1($openGLFeatureFactory.OPENGL)) {
            [DisplayInfoSingleton]::getInstance_0().process_0()
        } else {
            $thread = [Thread]::new().jinit_Thread_2([RepaintRunnable]::new().jinit_RepaintRunnable_1($canvas), $this.NAME)
            $thread.start_0()
        }
    }
    [void] onChangeRepaint_1($canvas) {
    }
}


