// Created by Crowbar 0.74

$modelname "gaz2975_gunfix.mdl"

$bodygroup ""
{
	studio "gaz2975_gunfix_body.smd"
}
$bodygroup ""
{
	studio "gaz2975_gunfix_hatch.smd"
}
$bodygroup ""
{
	studio "gaz2975_gunfix_turretbase.smd"
}
$bodygroup ""
{
	studio "gaz2975_kord.smd"
}
$bodygroup "rear wheel"
{
	studio "gaz2975_gunfix_wheel.smd"
	blank
}


$surfaceprop "metal"

$contents "solid"

$illumposition 0 0 30

$cdmaterials "models\glide\gaz2975\"
$cdmaterials "models\glide\gaz2975\ags\"

$texturegroup "skinfamilies"
{
	{ "body"  }
	{ "body2" }
	{ "body3" }
	{ "body4" }
}

$attachment "muzzle" "muzzle" 0 0 0 rotate 0 -180 0
$attachment "seat" "root" 0 0 0 rotate 0 -180 0
$attachment "gunner" "turret_yaw" 0 0 0 rotate 0 -180 0

$cbox 0 0 0 0 0 0

$bbox -152.297 -57.012 -41.859 162.365 59.651 129.946

$definebone "root" "" 0.3 0 0 0 89.904523 0 0 0 0 0 0 0
$definebone "turret_yaw" "root" 25.227497 0.343985 84.708405 0 0.001261 0 0 0 0 0 0 0
$definebone "turret_pitch" "turret_yaw" -26.027693 -5.371514 8.289787 0 -0.00063 0 0 0 0 0 0 0
$definebone "muzzle" "turret_pitch" -16.501577 -0.027378 4.927048 0 -0.00063 0 0 0 0 0 0 0
$definebone "hatch" "turret_yaw" 18.371187 6.420219 0.353821 0 -0.001089 0 0 0 0 0 0 0

$poseparameter "steer_wheels" -1 1 loop 0
$poseparameter "mg_aim_pitch" -30 30 loop 0
$poseparameter "mg_aim_yaw" -180 180 loop 360
$poseparameter "hatch_gunner" 0 1 loop 0

$weightlist "weights_hatch_gunner" {
	 "root" 0
	 "turret_yaw" 1
	 "turret_pitch" 1
	 "muzzle" 1
	 "hatch" 1
}

$weightlist "weights_mg_pitch" {
	 "root" 0
	 "turret_yaw" 0
	 "turret_pitch" 1
	 "muzzle" 1
	 "hatch" 0
}

$weightlist "weights_turning" {
	 "root" 0
	 "turret_yaw" 0
	 "turret_pitch" 0
	 "muzzle" 0
	 "steer" 1
	 "hatch" 0
}


$animation "hatch_gunner_min_corrective_animation" "gaz2975_gunfix_anims\hatch_gunner_min_corrective_animation.smd" {
	fps 30
}

$animation "hatch_gunner_max_corrective_animation" "gaz2975_gunfix_anims\hatch_gunner_max_corrective_animation.smd" {
	fps 30
}


$animation "mg_aim_y_1_corrective_animation" "gaz2975_gunfix_anims\mg_aim_y_1_corrective_animation.smd" {
	fps 30
}

$animation "mg_aim_y_2_corrective_animation" "gaz2975_gunfix_anims\mg_aim_y_2_corrective_animation.smd" {
	fps 30
}

$animation "mg_aim_y_3_corrective_animation" "gaz2975_gunfix_anims\mg_aim_y_3_corrective_animation.smd" {
	fps 30
}

$animation "mg_aim_y_4_corrective_animation" "gaz2975_gunfix_anims\mg_aim_y_4_corrective_animation.smd" {
	fps 30
}

$animation "mg_aim_p_1_corrective_animation" "gaz2975_gunfix_anims\mg_aim_p_1_corrective_animation.smd" {
	fps 30
}

$animation "mg_aim_p_2_corrective_animation" "gaz2975_gunfix_anims\mg_aim_p_2_corrective_animation.smd" {
	fps 30
}

$animation "neutral" "gaz2975_gunfix_anims\neutral.smd" {
	fps 30
}

$animation "hatch_gunner_min" "gaz2975_gunfix_anims\hatch_gunner_min.smd" {
	fps 30
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "hatch_gunner_min_corrective_animation" 0
	weightlist "weights_hatch_gunner"
}

$animation "hatch_gunner_max" "gaz2975_gunfix_anims\hatch_gunner_max.smd" {
	fps 30
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "hatch_gunner_max_corrective_animation" 0
	weightlist "weights_hatch_gunner"
}

$animation "mg_aim_p_1" "gaz2975_gunfix_anims\mg_aim_p_1.smd" {
	fps 30
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "mg_aim_p_1_corrective_animation" 0
	weightlist "weights_mg_pitch"
}

$animation "mg_aim_p_2" "gaz2975_gunfix_anims\mg_aim_p_2.smd" {
	fps 30
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "mg_aim_p_2_corrective_animation" 0
	weightlist "weights_mg_pitch"
}

$animation "mg_aim_y_1" "gaz2975_gunfix_anims\mg_aim_y_1.smd" {
	fps 30
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "mg_aim_y_1_corrective_animation" 0
	weightlist "weights_hatch_gunner"
}

$animation "mg_aim_y_2" "gaz2975_gunfix_anims\mg_aim_y_2.smd" {
	fps 30
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "mg_aim_y_2_corrective_animation" 0
	weightlist "weights_hatch_gunner"
}

$animation "mg_aim_y_3" "gaz2975_gunfix_anims\mg_aim_y_3.smd" {
	fps 30
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "mg_aim_y_3_corrective_animation" 0
	weightlist "weights_hatch_gunner"
}

$animation "mg_aim_y_4" "gaz2975_gunfix_anims\mg_aim_y_4.smd" {
	fps 30
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "mg_aim_y_4_corrective_animation" 0
	weightlist "weights_hatch_gunner"
}

$sequence "idle" {
	"gaz2975_gunfix_anims\idle.smd"
	fadein 0.2
	fadeout 0.2
	fps 30
}

$sequence "hatch_gunner" {
	"hatch_gunner_min"
	"hatch_gunner_max"
	autoplay
	blend "hatch_gunner" 0 1
	blendwidth 2
	delta
	fadein 0.2
	fadeout 0.2
	hidden
}

$sequence "mg_yaw" {
	"mg_aim_y_1"
	"mg_aim_y_2"
	"mg_aim_y_3"
	"mg_aim_y_4"
	autoplay
	blend "mg_aim_yaw" -180 180
	blendwidth 4
	delta
	fadein 0.2
	fadeout 0.2
}

$sequence "mg_pitch" {
	"mg_aim_p_1"
	"mg_aim_p_2"
	autoplay
	blend "mg_aim_pitch" -30 30
	blendwidth 2
	delta
	fadein 0.2
	fadeout 0.2
}

$collisionmodel "gaz2975_gunfix_physics.smd"
{
	$mass 1000
	$inertia 1
	$damping 0
	$rotdamping 0
	$rootbone " "
	$concave
	$maxconvexpieces 3

}
