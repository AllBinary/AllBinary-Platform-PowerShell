# Generated Code Do Not Modify
# package org.allbinary.game.ai.path

class BasicDirectionAIHelper : JObject {
    [object] $name = $null
    [object] $angleInfo = $null

    [void] initFields_BasicDirectionAIHelper() {
    }
    [object] jinit_BasicDirectionAIHelper_2($name_l, $angleInfo_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicDirectionAIHelper()
        $this.name = $name_l
        $this.angleInfo = $angleInfo_l
        return $this
    }
    [object] turnAI_1($frame) {
        $keyDirection = [JR]::i32(-1)
        $directionAngle = $this.angleInfo.getAngleIncrementInfo_0().getFrameAngle_1($frame)
        $angle = $this.angleInfo.getAngle_0()
        $degrees = [JMath]::abs_1([JR]::i32($directionAngle - $angle))
        if (($degrees -lt 180)) {
            if (($angle -gt $directionAngle)) {
                $keyDirection = [Canvas]::LEFT
            } elseif (($angle -lt $directionAngle)) {
                $keyDirection = [Canvas]::RIGHT
            }
        } else {
            if (($angle -gt $directionAngle)) {
                $keyDirection = [Canvas]::RIGHT
            } elseif (($angle -lt $directionAngle)) {
                $keyDirection = [Canvas]::LEFT
            }
        }
        return $keyDirection
        return $null
    }
    [object] getAIKeyPressed_1($frame) {
        $angle = [JR]::i16($this.angleInfo.getAngleIncrementInfo_0().getFrameAngle_1($frame.intValue_0()))
        if (($this.angleInfo.getAngle_0() -ne $angle)) {
            return $this.turnAI_1($frame.intValue_0())
        } else {
            return [Canvas]::UP
        }
        return $null
    }
    [object] getAIKeyPressedFromDirection_1($geographicMapDirectionData) {
        $keyDirection = [JR]::i32(-1)
        $angleIncrementInfo = $this.angleInfo.getAngleIncrementInfo_0()
        $directionFactory = [DirectionFactory]::getInstance_0()
        if (([JR]::eq($geographicMapDirectionData, $directionFactory.DOWN))) {
            $keyDirection = $this.getAIKeyPressed_1($angleIncrementInfo.DOWN_FRAME)
        } elseif (([JR]::eq($geographicMapDirectionData, $directionFactory.UP))) {
            $keyDirection = $this.getAIKeyPressed_1($angleIncrementInfo.UP_FRAME)
        } elseif (([JR]::eq($geographicMapDirectionData, $directionFactory.LEFT))) {
            $keyDirection = $this.getAIKeyPressed_1($angleIncrementInfo.LEFT_FRAME)
        } elseif (([JR]::eq($geographicMapDirectionData, $directionFactory.RIGHT))) {
            $keyDirection = $this.getAIKeyPressed_1($angleIncrementInfo.RIGHT_FRAME)
        }
        return $keyDirection
        return $null
    }
    [object] getAngleInfoP_0() {
        return $this.angleInfo
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
}


