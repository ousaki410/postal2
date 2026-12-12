Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.RevealErrands3.BeginState'
function BeginState()
{
	local float Duration;

	SpriteTurnOn(__NFUN_146__(ErrandNameBase, RevealErrand));
	// End:0x76
	if(Day.IsLocationTexActive(RevealErrand))
	{
		DudeComment = Day.GetErrandWhereComment(RevealErrand);
		// End:0x76
		if(__NFUN_130__(__NFUN_129__(bGoFast), __NFUN_119__(DudeComment, none)))
		{
			Duration = PlayDudeComment(DudeComment, ErrandWhereCommentPad, Duration);
		}
	}
	DelayedGotoState(PreferredTime(Duration), 'RevealErrands4');
	return;
}
