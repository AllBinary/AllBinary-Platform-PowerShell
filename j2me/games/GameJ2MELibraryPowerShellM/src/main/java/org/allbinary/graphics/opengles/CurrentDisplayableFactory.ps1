# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

class CurrentDisplayableFactory : JObject {
    [object] $commonStrings = $null
    [object] $canvasStrings = $null
    [object] $stringUtil = $null
    [object] $SET_DISPLAYABLE = $null
    [object] $SET_RUNNABLE = $null
    [object] $CLEAR_RUNNABLE = $null
    [object] $SET_USED_RUNNABLE = $null
    [object] $RUNNABLE_8 = $null
    [object] $RUNNABLE_WAS_ALREADY_IN_USE = $null
    [object] $DEFAULT_CHILD_NAME_LIST = $null
    [object] $displayable = $null
    [object] $openGlReadydisplayable = $null
    [object] $runnable_0 = $null
    [object] $usedRunnable = $null
    static [object] $instance = $null

    static CurrentDisplayableFactory() {
        [CurrentDisplayableFactory]::instance = [CurrentDisplayableFactory]::new().jinit_CurrentDisplayableFactory_0()
    }

    [void] initFields_CurrentDisplayableFactory() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.canvasStrings = [CanvasStrings]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.SET_DISPLAYABLE = 'setDisplayable'
        $this.SET_RUNNABLE = 'setRunnable'
        $this.CLEAR_RUNNABLE = 'clearRunnable'
        $this.SET_USED_RUNNABLE = 'setUsedRunnable'
        $this.RUNNABLE_8 = 'Runnable: '
        $this.RUNNABLE_WAS_ALREADY_IN_USE = 'Runnable was already in use: '
        $this.DEFAULT_CHILD_NAME_LIST = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.displayable = [NullDisplayable]::getInstance_0()
        $this.openGlReadydisplayable = [NullDisplayable]::getInstance_0()
        $this.runnable_0 = [NullWaitGameRunnable]::getInstance_0()
        $this.usedRunnable = [NullWaitGameRunnable]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [CurrentDisplayableFactory]::instance
        return $null
    }
    [object] jinit_CurrentDisplayableFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CurrentDisplayableFactory()
        $this.DEFAULT_CHILD_NAME_LIST.add_1($this.canvasStrings.ABOUT)
        $this.DEFAULT_CHILD_NAME_LIST.add_1($this.canvasStrings.OPTIONS)
        $this.DEFAULT_CHILD_NAME_LIST.add_1([GameInputMappingCanvas]::NAME)
        $this.DEFAULT_CHILD_NAME_LIST.add_1([GameInputMappingInstructionsCanvas]::NAME)
        $this.DEFAULT_CHILD_NAME_LIST.add_1([HighScoresCanvas]::NAME)
        return $this
    }
    [void] setMyCanvas_1($displayable_l) {
        if ([JR]::instanceOf($this.displayable, [MyCanvas])) {
            if ($displayable_l.hasChild_1($this.displayable)) {
                [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1('Child Displayable is already set for: ').append_1($this.stringUtil.toString_1($displayable_l)).toString_0(), $this, $this.SET_DISPLAYABLE)
                return
            }
        }
        $this.setDisplayable_1($displayable_l)
    }
    [void] setDisplayable_1($displayable_l) {
        $this.displayable = $displayable_l
        $this.setOpenGlReadydisplayable_1($displayable_l)
    }
    [void] setOpenGlReadydisplayable_1($openGlReadydisplayable_l) {
        $this.openGlReadydisplayable = $openGlReadydisplayable_l
        $this.update_0()
    }
    [object] getOpenGlReadydisplayable_0() {
        return $this.openGlReadydisplayable
        return $null
    }
    [void] setRunnable_1($runnable_l) {
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.RUNNABLE_8).append_1($this.stringUtil.toString_1($runnable_l)).toString_0(), $this, $this.SET_RUNNABLE)
        $this.runnable_0 = $runnable_l
        if ((-not [JR]::eq($this.usedRunnable, $this.runnable_0))) {
            $this.update_0()
        } else {
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.RUNNABLE_WAS_ALREADY_IN_USE).append_1($this.stringUtil.toString_1($runnable_l)).toString_0(), $this, $this.SET_RUNNABLE)
        }
    }
    [void] clearRunnable_0() {
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.RUNNABLE_8).append_1($this.stringUtil.toString_1([NullRunnable]::getInstance_0())).toString_0(), $this, $this.CLEAR_RUNNABLE)
        $this.setUsedRunnable_1([NullWaitGameRunnable]::getInstance_0())
    }
    [void] update_0() {
        if ($true) {
            $commonSeps = [CommonSeps]::getInstance_0()
            $features = [Features]::getInstance_0()
            $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
            $stringMaker.append_1($this.stringUtil.toString_1($this.openGlReadydisplayable))
            if (([SWTUtil]::isSWT -and (-not $features.isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)))) {
                [PreLogUtil]::put_3($stringMaker.append_1($commonSeps.SPACE).append_1([SWTUtil]::SWT).append_1($commonSeps.SPACE).append_1($this.RUNNABLE_8).append_1($this.stringUtil.toString_1([NullRunnable]::getInstance_0())).toString_0(), $this, $this.commonStrings.UPDATE)
                $this.setUsedRunnable_1([NullWaitGameRunnable]::getInstance_0())
            } elseif ([J2MEUtil]::isHTML_0()) {
                [PreLogUtil]::put_3($stringMaker.append_1($commonSeps.SPACE).append_1([GraphicsStrings]::getInstance_0().HTML).append_1($commonSeps.SPACE).append_1($this.RUNNABLE_8).append_1($this.stringUtil.toString_1($this.runnable_0)).toString_0(), $this, $this.commonStrings.UPDATE)
                $this.setUsedRunnable_1($this.runnable_0)
            } elseif ((([JR]::instanceOf($this.openGlReadydisplayable, [DemoCanvas]) -or [JR]::instanceOf($this.openGlReadydisplayable, [AllBinaryGameCanvas])) -or $features.isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL))) {
                [PreLogUtil]::put_3($stringMaker.append_1($commonSeps.SPACE).append_1([OpenGLFeatureFactory]::getInstance_0().OPENGL.toString_0()).append_1($commonSeps.SPACE).append_1($this.RUNNABLE_8).append_1($this.stringUtil.toString_1($this.runnable_0)).toString_0(), $this, $this.commonStrings.UPDATE)
                $this.setUsedRunnable_1($this.runnable_0)
            } else {
                [PreLogUtil]::put_3($stringMaker.append_1($this.RUNNABLE_8).append_1($this.stringUtil.toString_1([NullRunnable]::getInstance_0())).toString_0(), $this, $this.commonStrings.UPDATE)
                $this.setUsedRunnable_1([NullWaitGameRunnable]::getInstance_0())
            }
        }
    }
    [object] getDisplayable_0() {
        return $this.displayable
        return $null
    }
    [object] getUsedRunnable_0() {
        return $this.usedRunnable
        return $null
    }
    [void] setUsedRunnable_1($usedRunnable_l) {
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.RUNNABLE_8).append_1($this.stringUtil.toString_1($this.runnable_0)).append_1([CommonSeps]::getInstance_0().COLON_SEP).append_1($this.stringUtil.toString_1($usedRunnable_l)).toString_0(), $this, $this.SET_USED_RUNNABLE)
        $this.usedRunnable = $usedRunnable_l
    }
}


