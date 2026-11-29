# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class GameFeatureFactory : JObject {
    [object] $SOUND = $null
    [object] $MUSIC = $null
    [object] $SCREEN_SHAKE = $null
    [object] $POST_IMAGE_LOADING_MODIFICATION = $null
    [object] $HEALTH_BARS = $null
    [object] $DAMAGE_FLOATERS = $null
    [object] $GAME_INPUT_LAYER_PROCESSOR = $null
    [object] $ARTIFICIAL_INTELLEGENCE_PROCESSOR = $null
    [object] $COLLIDABLE_INTERFACE_LAYER_PROCESSOR = $null
    [object] $TICKABLE_LAYER_PROCESSOR = $null
    [object] $CHEATING = $null
    [object] $DROPPED_ITEMS = $null
    [object] $DROPPED_ITEMS_FROM_DEATH = $null
    [object] $TEST_DESTROYED_LAYER_PROCESSOR = $null
    [object] $COLLISIONS_WITH_SOURCE = $null
    [object] $COLLISIONS_FORCED_TWO_DIMENSIONAL = $null
    static [object] $instance = $null

    static GameFeatureFactory() {
        [GameFeatureFactory]::instance = [GameFeatureFactory]::new().jinit_GameFeatureFactory_0()
    }

    [void] initFields_GameFeatureFactory() {
        $this.SOUND = [GameFeature]::new().jinit_GameFeature_1('Sound')
        $this.MUSIC = [GameFeature]::new().jinit_GameFeature_1('Music')
        $this.SCREEN_SHAKE = [Feature]::new().jinit_Feature_1('Screen Shake')
        $this.POST_IMAGE_LOADING_MODIFICATION = [Feature]::new().jinit_Feature_1('Post Image Loading Modification (Scaling, Rotation, or Other)')
        $this.HEALTH_BARS = [GameFeature]::new().jinit_GameFeature_1('Health Bars')
        $this.DAMAGE_FLOATERS = [GameFeature]::new().jinit_GameFeature_1('Damage Floaters')
        $this.GAME_INPUT_LAYER_PROCESSOR = [GameFeature]::new().jinit_GameFeature_1('Game Input Layer Processor')
        $this.ARTIFICIAL_INTELLEGENCE_PROCESSOR = [GameFeature]::new().jinit_GameFeature_1('Artificial Intelligence Layer Processor')
        $this.COLLIDABLE_INTERFACE_LAYER_PROCESSOR = [GameFeature]::new().jinit_GameFeature_1('Collidable Interface Layer Processor')
        $this.TICKABLE_LAYER_PROCESSOR = [GameFeature]::new().jinit_GameFeature_1('Tickable Layer Processor')
        $this.CHEATING = [GameFeature]::new().jinit_GameFeature_1('Cheating')
        $this.DROPPED_ITEMS = [GameFeature]::new().jinit_GameFeature_1('Drops')
        $this.DROPPED_ITEMS_FROM_DEATH = [GameFeature]::new().jinit_GameFeature_1('Drops from Dead')
        $this.TEST_DESTROYED_LAYER_PROCESSOR = [GameFeature]::new().jinit_GameFeature_1('Destroyed Layer Processor')
        $this.COLLISIONS_WITH_SOURCE = [GameFeature]::new().jinit_GameFeature_1('Allow Collisions With Source')
        $this.COLLISIONS_FORCED_TWO_DIMENSIONAL = [GameFeature]::new().jinit_GameFeature_1('Collisions Forced Two Dimensional')
    }
    static [object] getInstance_0() {
        return [GameFeatureFactory]::instance
        return $null
    }
    [object] jinit_GameFeatureFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameFeatureFactory()
        return $this
    }
}


