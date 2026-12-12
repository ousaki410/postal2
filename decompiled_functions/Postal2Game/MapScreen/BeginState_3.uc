Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.RevealErrands4.BeginState'
function BeginState()
{
	local float Duration;

	// End:0x111
	if(Day.IsLocationTexActive(RevealErrand))
	{
		Duration = ErrandLocFadeTime;
		// End:0x5C
		if(__NFUN_119__(Sprites[__NFUN_146__(ErrandLocBase, RevealErrand)].Tex, none))
		{
			SpriteFadeIn(__NFUN_146__(ErrandLocBase, RevealErrand), Duration);
			PlayWritingSound();
		}
		DudeComment = Day.GetErrandFoundComment(RevealErrand);
		// End:0xA9
		if(__NFUN_130__(__NFUN_129__(bGoFast), __NFUN_119__(DudeComment, none)))
		{
			Duration = PlayDudeComment(DudeComment, ErrandLocCommentPad, Duration);
		}
		i = gs.RevealedLocationTex.Length;
		gs.RevealedLocationTex.Insert(i, 1);
		gs.RevealedLocationTex[i].Day = DayIndex;
		gs.RevealedLocationTex[i].Errand = RevealErrand;
	}
	DelayedGotoState(PreferredTime(Duration), 'RevealErrands5');
	return;
}
