Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.crossout1.BeginState'
function BeginState()
{
	local float Duration;

	// End:0x45
	if(__NFUN_119__(Sprites[__NFUN_146__(ErrandNameBase, CrossOutErrand)].Tex, none))
	{
		Duration = CrossoutFadeTime;
		SpriteFadeIn(__NFUN_146__(CrossoutBase, CrossOutErrand), Duration);
		PlayWritingSound();
	}
	DelayedGotoState(PreferredTime(Duration), 'crossout2');
	return;
}
