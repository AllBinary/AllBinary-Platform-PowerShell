# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class ScrollSelectionForm : PaintableForm {
    [object] $rectangleCollisionUtil = $null
    [object] $border = 0
    [object] $halfBorder = 0
    [object] $buttonBasicColor = $null
    [object] $scrollSelectionFormFormTypeItemIndexPaintable = $null
    [object] $formTypeItemIndexDx = $null
    [object] $paintable = $null
    [object] $adjustedExtraBorder = 0
    static [object] $NULL_SCROLL_SELECTION_FORM = $null
    static [object] $NULL_SCROLL_SELECTION_HORIZONTAL_FORM = $null
    static [object] $INSIDE_FORM = ' inside form'
    static [object] $IS_IN_FORM = 'isInForm'
    static [object] $GET_SELECTED_INDEX = 'getSelectedIndexForPoint'

    static ScrollSelectionForm() {
        [ScrollSelectionForm]::NULL_SCROLL_SELECTION_FORM = [NullUtil]::getInstance_0().NULL_OBJECT
        [ScrollSelectionForm]::NULL_SCROLL_SELECTION_HORIZONTAL_FORM = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_ScrollSelectionForm() {
        $this.rectangleCollisionUtil = [RectangleCollisionUtil]::getInstance_0()
        $this.scrollSelectionFormFormTypeItemIndexPaintable = [ItemIndexPaintable]::getInstance_0()
        $this.formTypeItemIndexDx = [ItemIndexDx]::getInstance_0()
        $this.paintable = [ItemPaintableFactory]::getInstance_0()
    }
    static [object] createForm_6($title, $items, $formPaintableFactory, $border_l, $backgroundBasicColor, $foregroundBasicColor) {
        try {
            if (([JR]::eq($formPaintableFactory, [ItemPaintableFactory]::getInstance_0()))) {
                return [ScrollSelectionForm]::new().jinit_ScrollSelectionForm_7($title, $items, $formPaintableFactory, $border_l, [JR]::i32(-3), $backgroundBasicColor, $foregroundBasicColor)
            } else {
                $commonStrings_l = [CommonStrings]::getInstance_0()
                $logUtil_l = [LogUtil]::getInstance_0()
                $logUtil_l.putF_3($commonStrings_l.EXCEPTION, $logUtil_l, $commonStrings_l.EXCEPTION)
                return [PaintableForm]::getNullPaintableForm_0()
            }
        } catch {
            $jcaughtN69757 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69757, [Exception])) {
                $e = $jcaughtN69757
            $commonStrings_l = [CommonStrings]::getInstance_0()
            $logUtil_l = [LogUtil]::getInstance_0()
            $logUtil_l.put_4($commonStrings_l.EXCEPTION, $logUtil_l, $commonStrings_l.EXCEPTION, $e)
            return [PaintableForm]::getNullPaintableForm_0()
            } else {
                throw $jcaughtN69757
            }
        }
        return $null
    }
    static [object] getNullScrollSelectionForm_0() {
        if (([JR]::eq([ScrollSelectionForm]::NULL_SCROLL_SELECTION_FORM, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [ScrollSelectionForm]::NULL_SCROLL_SELECTION_FORM = [ScrollSelectionForm]::createForm_6([StringUtil]::getInstance_0().EMPTY_STRING, [object[]]::new(0), [ItemPaintableFactory]::getInstance_0(), 0, [BasicColorFactory]::getInstance_0().BLACK, [BasicColorFactory]::getInstance_0().WHITE)
        }
        return [ScrollSelectionForm]::NULL_SCROLL_SELECTION_FORM
        return $null
    }
    static [object] getNullScrollSelectionFormHorizontal_0() {
        if (([JR]::eq([ScrollSelectionForm]::NULL_SCROLL_SELECTION_HORIZONTAL_FORM, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [ScrollSelectionForm]::NULL_SCROLL_SELECTION_HORIZONTAL_FORM = [ScrollSelectionForm]::createForm_6([StringUtil]::getInstance_0().EMPTY_STRING, [object[]]::new(0), [ItemPaintableFactory]::getInstance_0(), 0, [BasicColorFactory]::getInstance_0().BLACK, [BasicColorFactory]::getInstance_0().WHITE)
        }
        return [ScrollSelectionForm]::NULL_SCROLL_SELECTION_HORIZONTAL_FORM
        return $null
    }
    [object] jinit_ScrollSelectionForm_7($title, $items, $formPaintableFactory, $border_l, $adjustedExtraBorder_l, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_PaintableForm_4($title, $items, $backgroundBasicColor, $foregroundBasicColor)
        $this.initFields_ScrollSelectionForm()
        $this.adjustedExtraBorder = $adjustedExtraBorder_l
        $this.buttonBasicColor = $foregroundBasicColor
        $this.border = $border_l
        $this.halfBorder = (([int]$border_l -shr 1))
        $this.paintable = $formPaintableFactory.getInstanceItemPaintable_1($this)
        return $this
    }
    [void] init_2($rectangle_l, $formType_l) {
        ([PaintableForm]$this).init_2($rectangle_l, $formType_l)
        $formTypeFactory = [FormTypeFactory]::getInstance_0()
        if (([JR]::eq($formType_l, $formTypeFactory.HORIZONTAL_FORM))) {
            $this.scrollSelectionFormFormTypeItemIndexPaintable = [ScrollSelectionFormHorizontalPaintable]::new().jinit_ScrollSelectionFormHorizontalPaintable_1($this)
            $this.formTypeItemIndexDx = [ScrollSelectionFormHorizontalDx]::new().jinit_ScrollSelectionFormHorizontalDx_1($this)
        } elseif (([JR]::eq($formType_l, $formTypeFactory.VERTICAL_CENTER_FORM))) {
            $this.scrollSelectionFormFormTypeItemIndexPaintable = [ScrollSelectionFormVerticalPaintable]::new().jinit_ScrollSelectionFormVerticalPaintable_1($this)
            $this.formTypeItemIndexDx = [ScrollSelectionFormVericalDx]::new().jinit_ScrollSelectionFormVericalDx_1($this)
        } elseif (([JR]::eq($formType_l, $formTypeFactory.TEMP_HORIZONTAL_FORM))) {
            $this.scrollSelectionFormFormTypeItemIndexPaintable = [ScrollSelectionFormTempHorizontalPaintable]::new().jinit_ScrollSelectionFormTempHorizontalPaintable_1($this)
            $this.formTypeItemIndexDx = [ScrollSelectionFormTempHorizontalDx]::new().jinit_ScrollSelectionFormTempHorizontalDx_1($this)
        } elseif (([JR]::eq($formType_l, $formTypeFactory.NULL_FORM_TYPE))) {
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($formTypeFactory.UNK))
        }
    }
    [object] paintItemHorizontal_5($graphics, $index, $item, $x_l, $y_l) {
        $width = $item.getMinimumWidth_0()
        return [JR]::i32([JR]::i32($x_l + $width) + $this.border)
        return $null
    }
    [object] paintItemVertical_5($graphics, $index, $item, $x_l, $y_l) {
        $height = $item.getMinimumHeight_0()
        return [JR]::i32([JR]::i32($y_l + $height) + $this.border)
        return $null
    }
    [object] paintItemTempHorizontal_5($graphics, $index, $item, $x_l, $y_l) {
        return 0
        return $null
    }
    [object] getSelectedIndexForPointHorizontalDx_4($index, $item, $dx, $dy) {
        return [JR]::i32($dx - $this.halfBorder)
        return $null
    }
    [object] getSelectedIndexForPointVerticalDx_4($index, $item, $dx, $dy) {
        return [JR]::i32($dx + $this.getDiffX_1($item))
        return $null
    }
    [object] getSelectedIndexForPointTempHorizontalDx_4($index, $item, $dx, $dy) {
        return [JR]::i32($dx + $this.getDiffX_1($item))
        return $null
    }
    [object] append_1($item) {
        return ([PaintableForm]$this).append_1($item)
        return $null
    }
    [object] getSelectedItem_1($point) {
        $index = $this.getSelectedIndexForPoint_1($point)
        if (($index -ne [JR]::i32(-1))) {
            return $this.get_1($index)
        } else {
            return [ABCustomItem]::getNullInstance_0()
        }
        return $null
    }
    [object] getItemIndex_1($item) {
        $nextItem = $null
        $size = $this.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextItem = $this.get_1($index)
            if (([JR]::eq($nextItem, $item))) {
                return $index
            }
        }
        return [JR]::i32(-1)
        return $null
    }
    [object] getStartIndex_0() {
        return 0
        return $null
    }
    [object] getSelectedIndexForPoint_1($point) {
        $start = $this.getStartIndex_0()
        $size = $this.size_0()
        $dx = $this.getDx_0()
        $dy = $this.getDy_0()
        $formTypeFactory = [FormTypeFactory]::getInstance_0()
        $commonLabels = [CommonLabels]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($commonLabels.START_LABEL)
        $stringBuffer.appendint_1($start)
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1($commonLabels.TOTAL_LABEL)
        $stringBuffer.appendint_1($size)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, [ScrollSelectionForm]::GET_SELECTED_INDEX)
        $item = $null
        $width = 0
        $height = 0
        $diffX = 0
        $index = $start
        for (; ($index -lt $size); $index++) {
            $item = $this.get_1($index)
            $width = $item.getMinimumWidth_0()
            $height = $item.getMinimumHeight_0()
            $diffX = $this.formTypeItemIndexDx.getDx_4($index, $item, $dx, $dy)
            if ($this.rectangleCollisionUtil.isInside_6($diffX, [JR]::i32($dy - $this.halfBorder), [JR]::i32([JR]::i32($diffX + $width) + $this.border), [JR]::i32([JR]::i32([JR]::i32($dy + $height) + $this.halfBorder) + 1), $point.getX_0(), $point.getY_0())) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1($commonLabels.ITEM_LABEL)
                $stringBuffer.append_1($item.getLabel_0())
                $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
                $stringBuffer.append_1($commonLabels.INDEX_LABEL)
                $stringBuffer.appendint_1($index)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, [ScrollSelectionForm]::GET_SELECTED_INDEX)
                return $index
            }
            if (([JR]::eq($this.formType, $formTypeFactory.HORIZONTAL_FORM))) {
                $dx = [JR]::i32([JR]::i32($dx + $width) + $this.border)
                if (($dx -gt $this.rectangle.getMaxX_0())) {
                    break
                }
            } elseif (([JR]::eq($this.formType, $formTypeFactory.VERTICAL_CENTER_FORM))) {
                $dy = [JR]::i32([JR]::i32($dy + $height) + $this.border)
                if (($dy -gt $this.rectangle.getMaxY_0())) {
                    break
                }
            } elseif (([JR]::eq($this.formType, $formTypeFactory.NULL_FORM_TYPE))) {
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1($formTypeFactory.UNK))
            }
        }
        return [JR]::i32(-1)
        return $null
    }
    [object] processInputKey_1($gameKeyCode) {
        $formTypeFactory = [FormTypeFactory]::getInstance_0()
        if (($this.size_0() -eq 0)) {
            return [JR]::i32(-1)
        }
        $index = $this.getSelectedIndex_0()
        if ((([JR]::eq($this.formType, $formTypeFactory.HORIZONTAL_FORM)) -or ([JR]::eq($this.formType, $formTypeFactory.TEMP_HORIZONTAL_FORM)))) {
            if (([JR]::eq($gameKeyCode, [Canvas]::RIGHT))) {
                $index++
            } elseif (([JR]::eq($gameKeyCode, [Canvas]::LEFT))) {
                $index--
            }
        } elseif (([JR]::eq($this.formType, $formTypeFactory.VERTICAL_CENTER_FORM))) {
            if (([JR]::eq($gameKeyCode, [Canvas]::DOWN))) {
                $index++
            } elseif (([JR]::eq($gameKeyCode, [Canvas]::UP))) {
                $index--
            }
        } elseif (([JR]::eq($this.formType, $formTypeFactory.NULL_FORM_TYPE))) {
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($formTypeFactory.UNK))
        }
        $max = [JR]::i32($this.size_0() - 1)
        if (($index -lt 0)) {
            $this.setSelectedIndex_1(0)
        } elseif (($index -gt $max)) {
            $this.setSelectedIndex_1($max)
        } else {
            $this.setSelectedIndex_1($index)
        }
        return [JR]::i32(-1)
        return $null
    }
    [object] isInForm_1($point) {
        if ($this.rectangleCollisionUtil.isInside_6($this.x, ($this.y - $this.halfBorder), [JR]::i32($this.rectangle.getMaxX_0() + $this.border), [JR]::i32($this.rectangle.getMaxY_0() + $this.border), $point.getX_0(), $point.getY_0())) {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([StringUtil]::getInstance_0().toString_1($point)).append_1([ScrollSelectionForm]::INSIDE_FORM).toString_0(), $this, [ScrollSelectionForm]::IS_IN_FORM)
            return $true
        }
        return $false
        return $null
    }
    [object] paintItem_5($graphics, $index, $item, $x_l, $y_l) {
        $item.paintXY_3($graphics, $x_l, $y_l)
        $width = $item.getMinimumWidth_0()
        $height = $item.getMinimumHeight_0()
        $graphics.setColor_1($this.getButtonBasicColor_0().intValue_0())
        $adjustedBorder = 3
        $graphics.drawRect_4([JR]::i32([JR]::i32($x_l - $this.halfBorder) - $adjustedBorder), [JR]::i32([JR]::i32($y_l - $this.halfBorder) - $adjustedBorder), [JR]::i32([JR]::i32($width + $this.border) + $this.adjustedExtraBorder), [JR]::i32([JR]::i32($height + $this.border) + $this.adjustedExtraBorder))
        return $this.scrollSelectionFormFormTypeItemIndexPaintable.paint_5($graphics, $index, $item, $x_l, $y_l)
        return $null
    }
    [object] paintUnselectedItem_5($graphics, $index, $item, $x_l, $y_l) {
        $graphics.setColor_1($this.getButtonBasicColor_0().intValue_0())
        $item.paintUnselected_3($graphics, $x_l, $y_l)
        return $this.scrollSelectionFormFormTypeItemIndexPaintable.paint_5($graphics, $index, $item, $x_l, $y_l)
        return $null
    }
    [object] getDiffX_1($item) {
        return 0
        return $null
    }
    [object] getDx_0() {
        return $this.x
        return $null
    }
    [object] getDy_0() {
        return $this.y
        return $null
    }
    [void] setButtonBasicColor_1($buttonBasicColor_l) {
        $this.buttonBasicColor = $buttonBasicColor_l
    }
    [object] getButtonBasicColor_0() {
        return $this.buttonBasicColor
        return $null
    }
}


