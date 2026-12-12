Couldn't acquire array type for property tag 'Holes' in Class'Postal2Game.VoteScreen'.
PropertyTag value size error for 'Postal2Game.VoteScreen.Holes: Expected: 92, Actual: 1
Couldn't acquire array type for property tag 'Punches' in Class'Postal2Game.VoteScreen'.
PropertyTag value size error for 'Postal2Game.VoteScreen.Punches: Expected: 48, Actual: 1
class VoteScreen extends P2Screen
	config;

state FadeOutScreen
{
}

defaultproperties
{
	Holes=/* Array type was not detected. */
	Punches=/* Array type was not detected. */
	CursorName="P2Misc.Reticle.Reticle_CrosshairOpenLg"
	PunchSoundName="MiscSounds.KickingDoor"
	FadeInScreenSound=Sound'DudeDialog.dude_vote_whatmoron'
	BackgroundName="JakeWS.Misc.WSBallotTrans"
	TileName="JakeWS.Misc.WSBallotTile"
	bShowSubtitles=true
}
