# Generated Code Do Not Modify
# package tags.admin.customizers

class ViewCustomizersTag : StoreValidationTransformTag {

    [void] initFields_ViewCustomizersTag() {
    }
    [object] jinit_ViewCustomizersTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_ViewCustomizersTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            $this.setName_1('Add Validation Customizers View')
            $this.setObjectFile_1('views.admin.customizers.CustomizersValidationView')
            return ([StoreValidationTransformTag]$this).doStartTag_0()
        } catch {
            $jcaughtN67019 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67019, [Exception])) {
                $e = $jcaughtN67019
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ViewCustomizersTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67019
            }
        }
        return $null
    }
}


