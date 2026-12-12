Couldn't acquire array type for property tag 'SectionBackground' in Class'Postal2Game.P2HUD'.
PropertyTag value size error for 'Postal2Game.P2HUD.SectionBackground: Expected: 7, Actual: 1
Couldn't acquire array type for property tag 'IconPos' in Class'Postal2Game.P2HUD'.
PropertyTag value size error for 'Postal2Game.P2HUD.IconPos: Expected: 53, Actual: 1
Couldn't acquire array type for property tag 'InvTextPos' in Class'Postal2Game.P2HUD'.
PropertyTag value size error for 'Postal2Game.P2HUD.InvTextPos: Expected: 40, Actual: 1
Couldn't acquire array type for property tag 'WeapTextPos' in Class'Postal2Game.P2HUD'.
PropertyTag value size error for 'Postal2Game.P2HUD.WeapTextPos: Expected: 40, Actual: 1
Couldn't acquire array type for property tag 'WantedTextPos' in Class'Postal2Game.P2HUD'.
PropertyTag value size error for 'Postal2Game.P2HUD.WantedTextPos: Expected: 21, Actual: 1
Couldn't acquire array type for property tag 'startinjuries' in Class'Postal2Game.P2HUD'.
PropertyTag value size error for 'Postal2Game.P2HUD.startinjuries: Expected: 369, Actual: 1
Couldn't acquire array type for property tag 'walkinjuries' in Class'Postal2Game.P2HUD'.
PropertyTag value size error for 'Postal2Game.P2HUD.walkinjuries: Expected: 265, Actual: 1
Couldn't acquire array type for property tag 'stopinjuries' in Class'Postal2Game.P2HUD'.
PropertyTag value size error for 'Postal2Game.P2HUD.stopinjuries: Expected: 139, Actual: 1
Couldn't acquire array type for property tag 'garyeffects' in Class'Postal2Game.P2HUD'.
PropertyTag value size error for 'Postal2Game.P2HUD.garyeffects: Expected: 265, Actual: 1
Couldn't acquire array type for property tag 'catnipeffects' in Class'Postal2Game.P2HUD'.
PropertyTag value size error for 'Postal2Game.P2HUD.catnipeffects: Expected: 362, Actual: 1
class P2HUD extends FPSHUD
	config(User)
	hidecategories(Shadow);

function ();

defaultproperties
{
	WhiteColor=(R=255,G=255,B=255,A=255)
	DefaultIconColor=(R=220,G=220,B=220,A=255)
	YellowColor=(R=255,G=255,B=0,A=255)
	RedColor=(R=255,G=0,B=0,A=255)
	BlueColor=(R=0,G=0,B=255,A=255)
	HeartIcon=Texture'nathans.Inventory.heartinv'
	WantedIcon=Texture'HUDPack.Icons.icon_inv_badge'
	WantedBar=Texture'HUDPack.Icons.icon_inv_badge_slider'
	SectionBackground=/* Array type was not detected. */
	RadarBackground=Texture'P2Misc.Fish_Radar.Bass_Sniffer'
	RadarPlayer=Texture'P2Misc.Fish_Radar.boat'
	RadarNPC=Texture'P2Misc.Fish_Radar.Fish'
	RadarGlow=Texture'P2Misc.Fish_Radar.Bass_Sniffer_Lens'
	RadarTarget[0]=Texture'nathans.Chompy.Chompy1'
	RadarTarget[1]=Texture'nathans.Chompy.Chompy2'
	RadarCopHat=Texture'nathans.RadarPlugIns.cophat'
	RadarGun=Texture'nathans.RadarPlugIns.fishgun'
	BlackBox=Texture'nathans.Inventory.blackbox64'
	TopHurtBar=Texture'MPfx.softwhitedotbig'
	SideHurtBar=Texture'MPfx.softwhitedotbig'
	SkullHurtBar=Texture'HUDPack.Icons.YourDead'
	LipstickDecal=Texture'JW_textures.Seasonal.Kiss'
	SubBoxSize=1.0000000
	MaxSubtitlesLines=10
	SubLineH=23
	indentL=20
	indentT=5
	BorderH=10
	SubBoxW=800
	SubBoxBottom=150
	SubBoxBG=Texture'Postal2Game.TSubBox'
	SubBoxBGCorner=Texture'Postal2Game.TSubBoxCorner'
	IconPos=/* Array type was not detected. */
	InvTextPos=/* Array type was not detected. */
	WeapTextPos=/* Array type was not detected. */
	WantedTextPos=/* Array type was not detected. */
	FireModePos=(X=0.0200000,Y=0.9600000)
	InvIndex=1
	HealthIndex=2
	WantedIndex=3
	RadarHint0="Hey kids! It's Chompy,the Voodoo Fish!"
	RadarHint1="Use %KEY_SPECIAL_MOVEMENT% to start!"
	RadarHint2="TimeLeft: "
	RadarHint3="Steer Chompy towards other fish to gobble them up!"
	RadarHint4="Don't worry about getting hurt..."
	RadarHint5="Chompy's mystical energy will protect you!"
	RadarHint6="Go Chompy,Go!"
	RadarKillHint0="Okay kids... here comes Chompy!"
	RadarKillHint1="Oooh! That's gotta hurt..."
	RadarKillHint2="Just let his dark Voodoo powers do the work..."
	RadarStatsHint0="Chompy's hungry! Eat more next time."
	RadarStatsHint1="Way to go Chompy!"
	RadarStatsHint2="Fish eaten: "
	RadarStatsHint3="Prizes granted:"
	RadarStatsHint4="Use %KEY_SPECIAL_MOVEMENT% to return to normal gameplay."
	RadarDeadHint="Way to go Chompy!"
	RadarMouseHint="Use %KEY_SPECIAL_LOOK% to watch the show."
	RocketHint1="Press %KEY_Jump% to return to the Dude."
	RocketHint2="Press %KEY_SPECIAL_MOVEMENT% to control the rocket,%KEY_InventoryActivate% to detonate."
	RocketHint3="Your rocket is out of gas! Enjoy the ride down."
	SuicideHintMajor="Press %KEY_Fire% to end it all or %KEY_AltFire% to wuss out."
	SuicideHintMinor="Use %KEY_NextWeapon%/%KEY_PrevWeapon% to zoom in and out."
	SuicideHintMajorAlt="Press %KEY_AltFire% to wuss out."
	DeadMessage1="Press %KEY_GameOverRestart% to load"
	DeadMessage2="your most recent game."
	DeadDemoMessage1="Press %KEY_GameOverRestart% to"
	DeadDemoMessage2="return to the Main Menu."
	QuittingMessage="Quitting Game"
	LoadingMessageY=0.8100000
	EasySavingMessage="Easy Saving"
	AutoSavingMessage="Auto Saving"
	RestartingMessage="Restarting"
	ForcedSavingMessage="Saving"
	FireModeText="Firing mode:"
	RadarCow=Texture'P2Misc.Fish_Radar.CowIcon'
	TopSniperBar=Texture'MPfx.softblackdot'
	SideSniperBar=Texture'MPfx.softblackdot'
	KillBkgd=Texture'nathans.Inventory.bloodsplat-1'
	KillPos=(X=0.0650000,Y=0.1200000)
	KillOffset=(Y=0.1500000)
	startinjuries=/* Array type was not detected. */
	walkinjuries=/* Array type was not detected. */
	stopinjuries=/* Array type was not detected. */
	garyeffects=/* Array type was not detected. */
	catnipeffects=/* Array type was not detected. */
	CategoryFormats[0]=(XP=0.0200000,YP=0.0200000,Stack=2,FontSize=1,bAlwaysUseColor=true,Color=(R=180,G=10,B=10,A=255))
	CategoryFormats[1]=(XP=0.0200000,YP=0.9000000,VAlign=2,FontSize=1)
	CategoryFormats[2]=(XP=0.0200000,YP=0.9500000,VAlign=2)
	CategoryFormats[3]=(XP=0.0200000,YP=0.8500000,VAlign=2)
	CategoryFormats[4]=(XP=0.0200000,YP=0.8000000,VAlign=2)
}
