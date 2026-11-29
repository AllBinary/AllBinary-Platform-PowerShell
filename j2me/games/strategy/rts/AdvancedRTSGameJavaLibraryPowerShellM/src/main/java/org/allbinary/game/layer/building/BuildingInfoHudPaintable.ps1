# Generated Code Do Not Modify
# package org.allbinary.game.layer.building

class BuildingInfoHudPaintable : SelectionHudPaintable {
    [object] $logUtil = $null
    [object] $HEALTH = $null
    [object] $productivityHud = $null
    [object] $efficiencyHud = $null
    [object] $healthHud = $null
    [object] $maxHealthHud = $null
    [object] $rtsLayer = $null
    [object] $currentHealth = 0
    static [object] $instance = $null

    static BuildingInfoHudPaintable() {
        [BuildingInfoHudPaintable]::instance = [BuildingInfoHudPaintable]::new().jinit_BuildingInfoHudPaintable_0()
    }

    [void] initFields_BuildingInfoHudPaintable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.HEALTH = 'Health:'
        $this.rtsLayer = [NullPathFindingLayer]::NULL_PATH_FINDING_LAYER
        $this.currentHealth = 0
    }
    static [object] getInstance_0() {
        return [BuildingInfoHudPaintable]::instance
        return $null
    }
    [object] jinit_BuildingInfoHudPaintable_0() {
        $this.jinit_SelectionHudPaintable_0()
        $this.initFields_BuildingInfoHudPaintable()
        $numberStringHudFactory = [NumberStringHudFactory]::getInstance_0()
        $productivityHud_l = $numberStringHudFactory.NULL_NUMBER_STRING_HUD
        $efficiencyHud_l = $numberStringHudFactory.NULL_NUMBER_STRING_HUD
        $healthHud_l = $numberStringHudFactory.NULL_NUMBER_STRING_HUD
        $maxHealthHud_l = $numberStringHudFactory.NULL_NUMBER_STRING_HUD
        try {
            $basicHudFactory = [BasicHudFactory]::getInstance_0()
            $basicColor_l = $this.getBasicColorP_0()
            $textX_l = $this.textX
            $y_l = $this.y
            $productivityHud_l = [BuildingInfoHudPaintable_BuildingNumberHud]::new().jinit_BuildingInfoHudPaintable_BuildingNumberHud_9('Productivity:', 999, $basicHudFactory, $basicColor_l, $textX_l, $y_l, 1, 0, $true)
            $efficiencyHud_l = [BuildingInfoHudPaintable_BuildingNumberHud]::new().jinit_BuildingInfoHudPaintable_BuildingNumberHud_9('Efficiency:', 999, $basicHudFactory, $basicColor_l, $textX_l, $y_l, 2, 0, $false)
            $healthHud_l = [BuildingInfoHudPaintable_BuildingNumberHud]::new().jinit_BuildingInfoHudPaintable_BuildingNumberHud_9($this.HEALTH, 99999, $basicHudFactory, $basicColor_l, $textX_l, $y_l, 3, 0, $true)
            $maxHealthHud_l = [BuildingInfoHudPaintable_BuildingNumberHud]::new().jinit_BuildingInfoHudPaintable_BuildingNumberHud_9('/ ', 99999, $basicHudFactory, $basicColor_l, $textX_l, $y_l, 3, [JR]::i32($this.HEALTH.length_0() + 1), $false)
        } catch {
            $jcaughtN79819 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79819, [Exception])) {
                $e = $jcaughtN79819
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN79819
            }
        }
        $this.productivityHud = $productivityHud_l
        $this.efficiencyHud = $efficiencyHud_l
        $this.healthHud = $healthHud_l
        $this.maxHealthHud = $maxHealthHud_l
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $totalLength = [JR]::i32($this.HEALTH.length_0() + [MathUtil]::getInstance_0().getTotalDigits_1($this.currentHealth))
        $this.maxHealthHud.setX_1(($this.textX + [MyFontProcessor]::defaultStringWidth_2($font, $totalLength)))
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] setBasicColorP_1($basicColor_l) {
        ([SelectionHudPaintable]$this).setBasicColorP_1($basicColor_l)
        $this.productivityHud.setBasicColorP_1($basicColor_l)
        $this.efficiencyHud.setBasicColorP_1($basicColor_l)
        $this.healthHud.setBasicColorP_1($basicColor_l)
        $this.maxHealthHud.setBasicColorP_1($basicColor_l)
    }
    [void] paint_1($graphics) {
        ([SelectionHudPaintable]$this).paint_1($graphics)
        $this.myFontProcessor.process_1($graphics)
        $this.productivityHud.paint_1($graphics)
        $this.efficiencyHud.paint_1($graphics)
        $this.healthHud.paint_1($graphics)
        $this.maxHealthHud.paint_1($graphics)
        $this.getAnimationInterface_0().paintXY_3($graphics, $this.imageX, $this.y)
    }
    [void] updateSelectionInfo_0() {
        $buildingLayer = $this.rtsLayer
        $this.setName_1($buildingLayer.getName_0())
        $this.setAnimationInterface_1($buildingLayer.getVerticleBuildAnimationInterface_0())
        $this.productivityHud.set_1($buildingLayer.getProductivity_0())
        $this.efficiencyHud.set_1([JR]::idiv($buildingLayer.getEfficiency_0(), 100))
        $this.currentHealth = $buildingLayer.getHealthInterface_0().getHealth_0()
        $this.healthHud.set_1($this.currentHealth)
        $this.myFontProcessor = $this.updateMyFontProcessor
        $this.maxHealthHud.set_1($buildingLayer.getHealthInterface_0().getMaxHealth_0())
    }
    [void] setRtsLayer_1($rtsLayer_l) {
        $this.rtsLayer = $rtsLayer_l
    }
}

class BuildingInfoHudPaintable_BuildingNumberHud : NumberStringHud {
    [object] $baseTextX = 0
    [object] $baseY = 0
    [object] $row = 0
    [object] $prefixLength = 0
    [object] $positionBeforeMeasurement = $false

    [void] initFields_BuildingInfoHudPaintable_BuildingNumberHud() {
    }
        [object] jinit_BuildingInfoHudPaintable_BuildingNumberHud_9($label, $maximum, $basicHudFactory, $basicColor_l, $baseTextX_l, $baseY_l, $row_l, $prefixLength_l, $positionBeforeMeasurement_l) {
            $this.jinit_NumberStringHud_6($label, $maximum, $basicHudFactory.ABSOLUTE, $basicHudFactory.HORIZONTAL, 0, $basicColor_l)
            $this.initFields_BuildingInfoHudPaintable_BuildingNumberHud()
            $this.baseTextX = $baseTextX_l
            $this.baseY = $baseY_l
            $this.row = $row_l
            $this.prefixLength = $prefixLength_l
            $this.positionBeforeMeasurement = $positionBeforeMeasurement_l
            return $this
        }
        [void] updateMeasurement_1($graphics) {
            if ((-not $this.positionBeforeMeasurement)) {
                ([NumberStringHud]$this).updateMeasurement_1($graphics)
            }
            $font = $graphics.getFont_0()
            $this.updateMaxWidth = [JR]::i32($this.baseTextX + [JR]::imul($this.prefixLength, $font.getHeight_0()))
            $this.updateMaxHeight = [JR]::i32($this.baseY + [JR]::imul($this.row, $font.getHeight_0()))
            if ($this.positionBeforeMeasurement) {
                ([NumberStringHud]$this).updateMeasurement_1($graphics)
            }
        }
}


