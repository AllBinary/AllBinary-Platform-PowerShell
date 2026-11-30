# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class MultipleScrollSelectionHorizontalForm : ScrollSelectionForm {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $rectPaintable = $null
    [object] $multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = $null
    [object] $backgroundColor = 0
    [object] $myFontProcessor = $null
    [object] $logged = $false
    [object] $fontHeight = 0

    [void] initFields_MultipleScrollSelectionHorizontalForm() {
        $this.rectPaintable = [NullPaintable]::getInstance_0()
        $this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = [ItemIndexPaintable]::getInstance_0()
        $this.backgroundColor = [BasicColorFactory]::getInstance_0().TRANSPARENT_GREY.intValue_0()
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.logged = $false
        $this.fontHeight = 0
    }
    static [object] createForm_7($title, $items, $rectangle_l, $formType_l, $border_l, $backgroundBasicColor, $foregroundBasicColor) {
        $scrollSelectionForm = [MultipleScrollSelectionHorizontalForm]::new().jinit_MultipleScrollSelectionHorizontalForm_6($title, $items, [ItemPaintableFactory]::getInstance_0(), $border_l, $backgroundBasicColor, $foregroundBasicColor)
        $scrollSelectionForm.init_2($rectangle_l, $formType_l)
        return $scrollSelectionForm
        return $null
    }
    [object] jinit_MultipleScrollSelectionHorizontalForm_6($title, $items, $formPaintableFactory, $border_l, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_ScrollSelectionForm_7($title, $items, $formPaintableFactory, $border_l, 3, $backgroundBasicColor, $foregroundBasicColor)
        $this.initFields_MultipleScrollSelectionHorizontalForm()
        if (([J2MEUtil]::isJ2ME_0() -or [J2MEUtil]::isHTML_0())) {
        } else {
            $this.rectPaintable = [MultipleScrollSelectionFormRectPaintable]::new().jinit_MultipleScrollSelectionFormRectPaintable_1($this)
        }
        return $this
    }
    [void] fillRect_1($graphics) {
        $graphics.setColor_1($this.backgroundColor)
        $graphics.fillRect_4($this.x, $this.y, $this.rectangle.getWidth_0(), $this.rectangle.getHeight_0())
    }
    [void] init_2($rectangle_l, $formType_l) {
        ([ScrollSelectionForm]$this).init_2($rectangle_l, $formType_l)
        $formTypeFactory = [FormTypeFactory]::getInstance_0()
        if (([JR]::eq($formType_l, $formTypeFactory.HORIZONTAL_FORM))) {
            $this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = [MultipleScrollSelectionFormHorizontalPaintable]::new().jinit_MultipleScrollSelectionFormHorizontalPaintable_1($this)
        } elseif (([JR]::eq($formType_l, $formTypeFactory.VERTICAL_CENTER_FORM))) {
            $this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = [MultipleScrollSelectionFormVerticalPaintable]::new().jinit_MultipleScrollSelectionFormVerticalPaintable_1($this)
        } elseif (([JR]::eq($formType_l, $formTypeFactory.NULL_FORM_TYPE))) {
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($formTypeFactory.UNK))
        }
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.fontHeight = $font.getHeight_0()
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [object] paintHorizontal_5($graphics, $index, $item, $dx, $dy) {
        $dx2 = ($this.paintItem_5($graphics, $index, $item, $dx, $dy) + $this.border)
        $this.paintable.paint_4($graphics, $index, $dx, $dy)
        $dx = $dx2
        return $dx
        return $null
    }
    [object] paintVertical_5($graphics, $index, $item, $dx, $dy) {
        $this.paintItem_5($graphics, $index, $item, $dx, $dy)
        $this.paintable.paint_4($graphics, $index, $dx, $dy)
        return $dx
        return $null
    }
    [object] getStartIndex_0() {
        return $this.getSelectedIndex_0()
        return $null
    }
    [void] paint_1($graphics) {
        try {
            $this.myFontProcessor.process_1($graphics)
            $start = $this.getStartIndex_0()
            $size = $this.size_0()
            $dx = $this.x
            $dy = $this.y
            $this.rectPaintable.paint_1($graphics)
            $graphics.drawString_4($this.getTitle_0(), $this.x, ($this.y - $this.fontHeight), 0)
            $item = $null
            $index = $start
            for (; ($index -lt $size); $index++) {
                $item = $this.get_1($index)
                if (($dx -ge $this.rectangle.getMaxX_0())) {
                    if ($this.logged) {
                    } else {
                        $this.logged = $true
                        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1('painting beyond maxx: ').appendint_1($this.rectangle.getMaxX_0()).toString_0(), $this, $this.canvasStrings.PAINT)
                    }
                }
                $dx = $this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable.paint_5($graphics, $index, $item, $dx, $dy)
            }
        } catch {
            $jcaughtN71022 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71022, [Exception])) {
                $e = $jcaughtN71022
            [PreLogUtil]::put_3($this.commonStrings.EXCEPTION, $this, $this.canvasStrings.PAINT)
            } else {
                throw $jcaughtN71022
            }
        }
    }
}


