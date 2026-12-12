Couldn't acquire array type for property tag 'AltHandsSkins' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.AltHandsSkins: Expected: 4, Actual: 1
Couldn't acquire array type for property tag 'ReplaceHandsSkins' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.ReplaceHandsSkins: Expected: 34, Actual: 1
Couldn't acquire array type for property tag 'DeathHints1' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.DeathHints1: Expected: 249, Actual: 1
Couldn't acquire array type for property tag 'DeathHints2' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.DeathHints2: Expected: 207, Actual: 1
Couldn't acquire array type for property tag 'DeathHints3' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.DeathHints3: Expected: 267, Actual: 1
Couldn't acquire array type for property tag 'FireDeathHints1' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.FireDeathHints1: Expected: 181, Actual: 1
Couldn't acquire array type for property tag 'POSTALHints1' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.POSTALHints1: Expected: 226, Actual: 1
Couldn't acquire array type for property tag 'POSTALHints2' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.POSTALHints2: Expected: 224, Actual: 1
Couldn't acquire array type for property tag 'POSTALHints3' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.POSTALHints3: Expected: 276, Actual: 1
Couldn't acquire array type for property tag 'ImpossibleHints' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.ImpossibleHints: Expected: 147, Actual: 1
Couldn't acquire array type for property tag 'LudicrousHints1' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.LudicrousHints1: Expected: 123, Actual: 1
Couldn't acquire array type for property tag 'LudicrousHints1Alt' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.LudicrousHints1Alt: Expected: 95, Actual: 1
Couldn't acquire array type for property tag 'LudicrousHints2' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.LudicrousHints2: Expected: 321, Actual: 1
Couldn't acquire array type for property tag 'LudicrousHints3' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.LudicrousHints3: Expected: 133, Actual: 1
Couldn't acquire array type for property tag 'LudicrousHints4' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.LudicrousHints4: Expected: 220, Actual: 1
Couldn't acquire array type for property tag 'LudicrousHints5' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.LudicrousHints5: Expected: 195, Actual: 1
Couldn't acquire array type for property tag 'LudicrousHints6' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.LudicrousHints6: Expected: 119, Actual: 1
Couldn't acquire array type for property tag 'DudeBladeKill' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.DudeBladeKill: Expected: 17, Actual: 1
Couldn't acquire array type for property tag 'DudeHalloweenKill' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.DudeHalloweenKill: Expected: 13, Actual: 1
Couldn't acquire array type for property tag 'DudeZombieKill' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.DudeZombieKill: Expected: 11, Actual: 1
Couldn't acquire array type for property tag 'DudeMacheteThrow' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.DudeMacheteThrow: Expected: 7, Actual: 1
Couldn't acquire array type for property tag 'DudeMacheteCatch' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.DudeMacheteCatch: Expected: 9, Actual: 1
Couldn't acquire array type for property tag 'DudeButtHit' in Class'Postal2Game.P2Player'.
PropertyTag value size error for 'Postal2Game.P2Player.DudeButtHit: Expected: 9, Actual: 1
class P2Player extends FPSPlayer
	config(User)
	hidecategories(Shadow);

function ();

defaultproperties
{
	bAutoSwitchOnEmpty=true
	LastWeaponGroupPee=1
	DefaultHandsTexture=Texture'MP_FPArms.LS_arms.LS_hands_dude'
	DefaultClassicHandsTexture=Texture'WeaponSkins.Dude_Hands'
	AltHandsSkins=/* Array type was not detected. */
	ReplaceHandsSkins=/* Array type was not detected. */
	SayThingsOnGuyDeathFreq=0.2200000
	SayThingsOnZombieKillFreq=0.0400000
	SayThingsOnGuyBurningDeathFreq=0.4000000
	SayThingsOnWeaponFire=0.2000000
	CrackHintTimes[0]=10
	CrackHintTimes[1]=30
	CrackHintTimes[2]=60
	CrackDamagePercentage=0.2500000
	CrackStartTime=400.0000000
	TimeForMapReminder=900.0000000
	MapReminderRefresh=20.0000000
	BodySpeed=1.0000000
	StuckText1="You look like you're stuck."
	StuckText2="There you go... now stay outta that spot!"
	MuggerHint1="They sound serious! Better drop your"
	MuggerHint2="money if you don't want to get hurt."
	MuggerHint3="Find the money in your inventory with %KEY_InventoryPrevious%/%KEY_InventoryNext%"
	MuggerHint4="and press %KEY_ThrowPowerup% to drop it before they shoot!"
	CheckMapText1="Press %KEY_QuickUseMap% to check the map for errands to complete."
	CheckMapText2="HEY! Press %KEY_QuickUseMap% to check the freakin' map for errands to do!"
	CheckMapText3="PRESS %KEY_QUICKUSEMAP% TO CHECK THE MAP AND LOOK AT YOUR ERRANDS!"
	CheckMapText4="THIS ANNOYING MESSAGE WILL GO AWAY IF YOU PRESS %KEY_QUICKUSEMAP%!"
	NoMoreHealthItems="You're out of healing items."
	DeathHints1=/* Array type was not detected. */
	DeathHints2=/* Array type was not detected. */
	DeathHints3=/* Array type was not detected. */
	FireDeathHints1=/* Array type was not detected. */
	POSTALHints1=/* Array type was not detected. */
	POSTALHints2=/* Array type was not detected. */
	POSTALHints3=/* Array type was not detected. */
	ImpossibleHints=/* Array type was not detected. */
	LudicrousHints1=/* Array type was not detected. */
	LudicrousHints1Alt=/* Array type was not detected. */
	LudicrousHints2=/* Array type was not detected. */
	LudicrousHints3=/* Array type was not detected. */
	LudicrousHints4=/* Array type was not detected. */
	LudicrousHints5=/* Array type was not detected. */
	LudicrousHints6=/* Array type was not detected. */
	HeartBeatSpeed=5.0000000
	HeartBeatSpeedAdd=14.0000000
	HeartScale=0.5000000
	HintsOnText="Inventory and weapon hints on are On."
	HintsOffText="Inventory and weapon hints on are Off."
	CheatsOnText="Cheats are enabled. Hope you're happy."
	CheatsOffText="Cheats are disabled. Restart the game to re-enable achievements."
	SissyOffText="Don't be a sissy. Cheats are not allowed in this mode. :)"
	RadarSize=200.0000000
	RadarShowRadius=80.0000000
	RadarScale=0.0400000
	RadarMaxZ=200.0000000
	RadarBackY=1.0000000
	RadarTargetMusic=Sound'MiscSounds.Props.TargetMusic'
	RadarTargetHitMarker=Class'Postal2Game.PawnShotMarker'
	SuicideStartMarker=Class'Postal2Game.PawnShotMarker'
	RadarClickSound=Sound'MiscSounds.Radar.RadarClick'
	RadarBuzzSound=Sound'MiscSounds.Radar.RadarBuzz'
	TargetAttackSounds[0]=Sound'AnimalSounds.Dog.dog_biting2'
	TargetAttackSounds[1]=Sound'AnimalSounds.Dog.dog_biting3'
	QuickKillGoodEndSound=Sound'LevelSounds.train_cross_bell_LP'
	QuickKillBadEndSound=Sound'AmbientSounds.FactoryBuzzer'
	RagdollMax=10
	Reticles[0]=Texture'P2Misc.Reticle.Reticle_Crosshair_Redline'
	Reticles[1]=Texture'P2Misc.Reticle.Reticle_Crosshair_Circular'
	Reticles[2]=Texture'P2Misc.Reticle.Reticle_Crosshair_Cross'
	Reticles[3]=Texture'P2Misc.Reticle.Reticle_Crosshair_WhiteLine'
	Reticles[4]=Texture'P2Misc.Reticle.Reticle_CrosshairOpenLg'
	Reticles[5]=Texture'P2Misc.Reticle.Reticle_CrosshairOpen'
	Reticles[6]=Texture'P2Misc.Reticle.Reticle_Red4Dots'
	Reticles[7]=Texture'P2Misc.Reticle.Reticle_GreenDot'
	Reticles[8]=Texture'P2Misc.Reticle.Reticle_RedDot'
	ReticleColor=(R=255,G=255,B=255,A=90)
	ReticleNum=1
	ReticleAlpha=90
	ShowBlood=true
	HurtBarAlpha=255
	HudViewState=3
	bWeaponBob=true
	bMpHints=true
	ShakeRotMag=(X=300.0000000,Y=50.0000000,Z=50.0000000)
	ShakeRotRate=(X=10000.0000000,Y=10000.0000000,Z=10000.0000000)
	ShakeRotTime=6.0000000
	ShakeOffsetMag=(X=5.0000000,Y=5.0000000,Z=5.0000000)
	ShakeOffsetRate=(X=1000.0000000,Y=1000.0000000,Z=1000.0000000)
	ShakeOffsetTime=6.0000000
	DudeBladeKill=/* Array type was not detected. */
	DudeHalloweenKill=/* Array type was not detected. */
	DudeZombieKill=/* Array type was not detected. */
	DudeMacheteThrow=/* Array type was not detected. */
	DudeMacheteCatch=/* Array type was not detected. */
	DudeButtHit=/* Array type was not detected. */
	SayThingsOnCatch=0.2000000
	SayThingsOnThrow=0.2000000
	JoySensitivity=1.4000000
	LookSensitivityX=1.4000000
	LookSensitivityY=1.5000000
	NewReticles[0]=Texture'xPatchTex.Crosshairs.Crosshair_01'
	NewReticles[1]=Texture'xPatchTex.Crosshairs.Crosshair_03'
	NewReticles[2]=Texture'xPatchTex.Crosshairs.Crosshair_02'
	NewReticles[3]=Texture'xPatchTex.Crosshairs.Crosshair_04'
	NewReticles[4]=Texture'xPatchTex.Crosshairs.Crosshair_05'
	NewReticles[5]=Texture'xPatchTex.Crosshairs.Crosshair_06'
	NewReticles[6]=Texture'xPatchTex.Crosshairs.Crosshair_07'
	NewReticles[7]=Texture'xPatchTex.Crosshairs.Crosshair_08'
	ReticleRed=136
	ReticleGreen=255
	ReticleBlue=136
	ReticleSize=1.0000000
	ReticleGroup=1
	bHUDCrosshair=true
	CameraDist=7.0000000
	QuickSaveString="Saving"
	TransientSoundRadius=100.0000000
}
