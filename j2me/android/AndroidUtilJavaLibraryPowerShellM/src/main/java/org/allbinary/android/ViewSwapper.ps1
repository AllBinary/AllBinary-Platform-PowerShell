# Generated Code Do Not Modify
# package org.allbinary.android

class ViewSwapper : JObject {
    [object] $rootViewId = 0
    [object] $activity = $null
    [object] $currentMainViewId = 0
    [object] $mainViewArray = $null
    [object] $topViewArray = $null
    static [object] $NULL_VIEW_ARRAY = $null

    static ViewSwapper() {
        [ViewSwapper]::NULL_VIEW_ARRAY = [object[]]::new(0)
    }

    [void] initFields_ViewSwapper() {
        $this.currentMainViewId = [JR]::i32(-1)
        $this.mainViewArray = [ViewSwapper]::NULL_VIEW_ARRAY
        $this.topViewArray = [ViewSwapper]::NULL_VIEW_ARRAY
    }
    [object] jinit_ViewSwapper_2($activity_l, $rootViewId_l) {
        $this.jinit_JObject_0()
        $this.initFields_ViewSwapper()
        $this.activity = $activity_l
        $this.rootViewId = $rootViewId_l
        return $this
    }
    [void] setMainViews_1($viewArray) {
        $this.mainViewArray = $viewArray
    }
    [void] setTopViewArray_1($topViewArray_l) {
        $this.topViewArray = $topViewArray_l
    }
    [void] setMainView_1($id) {
        $viewGroup = $this.activity.findViewById_1($this.rootViewId)
        if (($id -ne $this.currentMainViewId)) {
            $index = 0
            for (; ($index -lt $this.topViewArray.Length); $index++) {
                $viewGroup.removeView_1($this.topViewArray[$index])
            }
            $index = 0
            for (; ($index -lt $this.mainViewArray.Length); $index++) {
                if ((-not [JR]::eq($id, $this.mainViewArray[$index].getId_0()))) {
                    $viewGroup.removeView_1($this.mainViewArray[$index])
                }
            }
            $index = 0
            for (; ($index -lt $this.mainViewArray.Length); $index++) {
                if (([JR]::eq($id, $this.mainViewArray[$index].getId_0()))) {
                    $viewGroup.addView_1($this.mainViewArray[$index])
                    $this.currentMainViewId = $id
                }
            }
            $index = 0
            for (; ($index -lt $this.topViewArray.Length); $index++) {
                $viewGroup.addView_1($this.topViewArray[$index])
            }
        }
    }
}


