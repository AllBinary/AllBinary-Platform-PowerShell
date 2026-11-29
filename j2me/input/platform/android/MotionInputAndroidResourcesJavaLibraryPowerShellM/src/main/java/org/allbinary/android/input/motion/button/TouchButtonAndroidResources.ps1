# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.button

class TouchButtonAndroidResources : Init {

    [void] initFields_TouchButtonAndroidResources() {
    }

    [object] jinit_TouchButtonAndroidResources_0() {
        $this.jinit_Init_0()
        $this.initFields_TouchButtonAndroidResources()
        return $this
    }
    [void] init_0() {
        $resourceUtil = [ResourceUtil]::getInstance_0()
        $androidResources = [AndroidResources]::getInstance_0()
        $RESOURCE_STRING_ARRAY = [object[]]@([TouchButtonBlankResource]::getInstance_0(), [TouchButtonGenericActionResource]::getInstance_0(), [TouchButtonStartResource]::getInstance_0(), [TouchButtonUpResource]::getInstance_0(), [TouchButtonDownResource]::getInstance_0(), [TouchButtonTurnLeftResource]::getInstance_0(), [TouchButtonTurnRightResource]::getInstance_0(), [TouchButtonStrafeLeftResource]::getInstance_0(), [TouchButtonStrafeRightResource]::getInstance_0())
        $RESOURCE_ARRAY = [int[]]::new($RESOURCE_STRING_ARRAY.Length)
        if (([CommonButtons]::getInstance_0().STANDARD_BUTTON_SIZE -eq 128)) {
            $RESOURCE_ARRAY[0] = $androidResources.raw.touch_button_128_by_128
            $RESOURCE_ARRAY[1] = $androidResources.raw.touch_button_generic_action_128_by_128
            $RESOURCE_ARRAY[2] = $androidResources.raw.touch_button_start_128_by_128
            $RESOURCE_ARRAY[3] = $androidResources.raw.touch_button_up_arrow_128_by_128
            $RESOURCE_ARRAY[4] = $androidResources.raw.touch_button_down_arrow_128_by_128
            $RESOURCE_ARRAY[5] = $androidResources.raw.touch_button_turn_left_arrow_128_by_128
            $RESOURCE_ARRAY[6] = $androidResources.raw.touch_button_turn_right_arrow_128_by_128
            $RESOURCE_ARRAY[7] = $androidResources.raw.touch_button_strafe_left_arrow_128_by_128
            $RESOURCE_ARRAY[8] = $androidResources.raw.touch_button_strafe_right_arrow_128_by_128
            if ([OperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0().isOverScan_0()) {
                $resourceUtil.addResource_2($RESOURCE_STRING_ARRAY[2].HINT, [JInteger]::valueOf_1($androidResources.raw.ouya_o))
            }
        } else {
            $RESOURCE_ARRAY[0] = $androidResources.raw.touch_button_64_by_64
            $RESOURCE_ARRAY[1] = $androidResources.raw.touch_button_generic_action_64_by_64
            $RESOURCE_ARRAY[2] = $androidResources.raw.touch_button_start_64_by_64
            $RESOURCE_ARRAY[3] = $androidResources.raw.touch_button_up_arrow_64_by_64
            $RESOURCE_ARRAY[4] = $androidResources.raw.touch_button_down_arrow_64_by_64
            $RESOURCE_ARRAY[5] = $androidResources.raw.touch_button_turn_left_arrow_64_by_64
            $RESOURCE_ARRAY[6] = $androidResources.raw.touch_button_turn_right_arrow_64_by_64
            $RESOURCE_ARRAY[7] = $androidResources.raw.touch_button_strafe_left_arrow_64_by_64
            $RESOURCE_ARRAY[8] = $androidResources.raw.touch_button_strafe_right_arrow_64_by_64
        }
        $index = 0
        for (; ($index -lt $RESOURCE_ARRAY.Length); $index++) {
            $resourceUtil.addResource_2($RESOURCE_STRING_ARRAY[$index].RESOURCE, [JInteger]::valueOf_1($RESOURCE_ARRAY[$index]))
        }
    }
}


