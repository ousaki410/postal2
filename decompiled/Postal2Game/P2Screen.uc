class P2Screen extends Interaction
	abstract
	config;

state FadeInGame
{
}

defaultproperties
{
	bFadeGameInOut=true
	FadeInGameTime=0.3000000
	FadeOutGameTime=0.3000000
	bFadeScreenInOut=true
	FadeInScreenTime=0.5000000
	FadeOutScreenTime=0.5000000
	FadeInSongTime=1.0000000
	FadeOutSongTime=1.0000000
	bEndWhenTraveling=true
	Message="Press %KEY_WantsToSkip% to continue."
	MsgX=0.5000000
	MsgY=0.9500000
	MsgFlashRate=0.5000000
	MinRes="640x480"
	FadeScreenMat=Texture'nathans.Inventory.blackbox64'
	FontInfoClass="FPSGame.FontInfo"
	bStretch=true
	bActive=false
}
