Couldn't acquire array type for property tag 'ErrandPositions' in Class'Postal2Game.MapScreen'.
PropertyTag value size error for 'Postal2Game.MapScreen.ErrandPositions: Expected: 85, Actual: 1
Couldn't acquire array type for property tag 'CrossoutTex' in Class'Postal2Game.MapScreen'.
PropertyTag value size error for 'Postal2Game.MapScreen.CrossoutTex: Expected: 9, Actual: 1
Couldn't acquire array type for property tag 'HaterDesPositions' in Class'Postal2Game.MapScreen'.
PropertyTag value size error for 'Postal2Game.MapScreen.HaterDesPositions: Expected: 73, Actual: 1
Couldn't acquire array type for property tag 'HaterPicPositions' in Class'Postal2Game.MapScreen'.
PropertyTag value size error for 'Postal2Game.MapScreen.HaterPicPositions: Expected: 73, Actual: 1
Couldn't acquire array type for property tag 'WritingSounds' in Class'Postal2Game.MapScreen'.
PropertyTag value size error for 'Postal2Game.MapScreen.WritingSounds: Expected: 5, Actual: 1
Couldn't acquire array type for property tag 'DudeGoHomeSounds' in Class'Postal2Game.MapScreen'.
PropertyTag value size error for 'Postal2Game.MapScreen.DudeGoHomeSounds: Expected: 3, Actual: 1
Couldn't acquire array type for property tag 'DudeLostOnMap' in Class'Postal2Game.MapScreen'.
PropertyTag value size error for 'Postal2Game.MapScreen.DudeLostOnMap: Expected: 9, Actual: 1
Couldn't acquire array type for property tag 'MapPositions' in Class'Postal2Game.MapScreen'.
PropertyTag value size error for 'Postal2Game.MapScreen.MapPositions: Expected: 961, Actual: 1
class MapScreen extends P2Screen
	config;

state HoldScreen extends ShowScreen
{
}

defaultproperties
{
	ErrandPositions=/* Array type was not detected. */
	ErrandNameFadeTime=1.0000000
	ErrandNameCommentPad=0.5000000
	ErrandWhereCommentPad=0.5000000
	ErrandLocFadeTime=1.0000000
	ErrandLocCommentPad=0.5000000
	CrossoutTex=/* Array type was not detected. */
	CrossoutFadeTime=1.0000000
	CrossoutCommentPad=0.5000000
	HaterDesPositions=/* Array type was not detected. */
	HaterPicPositions=/* Array type was not detected. */
	HateTitleTex=Texture'P2Misc.Map.Hate_Title'
	HateTitlePosition=(X=182.0000000,Y=2.0000000,Z=0.0000000)
	HaterTitleFadeTime=1.0000000
	HaterTitlePad=0.5000000
	HaterPicFadeTime=1.0000000
	HaterPicPad=0.5000000
	HaterDesFadeTime=1.0000000
	HaterDesPad=0.5000000
	HaterBetweenTime=0.2000000
	HaterCommentPad=0.5000000
	BlackBox=Texture'nathans.Inventory.blackbox64'
	PreReadyForHome=1.0000000
	BigHoldTime=1.5000000
	FastTime=0.2000000
	WritingSounds=/* Array type was not detected. */
	DudeGoHomeSounds=/* Array type was not detected. */
	DudeLostOnMap=/* Array type was not detected. */
	WritingVolume=0.2000000
	DudeVolume=1.0000000
	HeadMesh=StaticMesh'stuff.stuff1.ArrowBox'
	HeadScaleMin=0.0130000
	HeadScaleMax=0.0160000
	HeadScaleGiant=1.0000000
	TrailMesh=StaticMesh'stuff.stuff1.DashBox'
	TrailScaleMin=0.0015000
	TrailScaleMax=0.0020000
	TrailUpdateDistance=500.0000000
	TrailPulseCycle=2.0000000
	DebugTex1=Texture'P2Misc.Reticle.Reticle_CrosshairOpen'
	DebugTex2=Texture'P2Misc.Reticle.Reticle_CrosshairOpenLg'
	MapPositions=/* Array type was not detected. */
	ReminderMessage1="Look at the yellow pad of paper in the lower-left"
	ReminderMessage2="of the screen. Decide on an errand to complete."
	ReminderMessage3="Now, examine the map and find out where to"
	ReminderMessage4="journey in order to complete it."
	ReminderMessage5="OR, ignore this and keep having fun screwing around!"
	ReminderMsgX=0.5000000
	ReminderMsgY=0.0200000
	ReminderYInc=0.0350000
	Song="map_muzak.ogg"
	FadeInScreenSound=Sound'MiscSounds.Map.MapUncrumple'
	FadeOutScreenSound=Sound'MiscSounds.Map.MapCrumple'
	bEnableLogging=true
	bShowSubtitles=true
}
