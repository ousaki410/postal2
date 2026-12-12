Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.crossout2.BeginState'
function BeginState()
{
	local float Duration;

	// End:0x2F
	if(__NFUN_119__(Sprites[__NFUN_146__(ErrandNameBase, CrossOutErrand)].Tex, none))
	{
		SpriteTurnOn(__NFUN_146__(CrossoutBase, CrossOutErrand));
	}
	// End:0x74
	if(__NFUN_119__(Sprites[__NFUN_146__(ErrandLocCrossBase, CrossOutErrand)].Tex, none))
	{
		Duration = CrossoutFadeTime;
		SpriteFadeIn(__NFUN_146__(ErrandLocCrossBase, CrossOutErrand), Duration);
		PlayWritingSound();
	}
	// End:0xA9
	if(__NFUN_129__(bGoFast))
	{
		Duration = PlayDudeComment(Day.GetErrandCompletedComment(CrossOutErrand), CrossoutCommentPad, Duration);
	}
	DelayedGotoState(PreferredTime(Duration), 'crossout3');
	return;
}
