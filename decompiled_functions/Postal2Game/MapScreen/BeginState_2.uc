Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.NewHaters2.BeginState'
function BeginState()
{
	local float Duration;

	Duration = HaterPicFadeTime;
	SpriteFadeIn(__NFUN_146__(HaterPicBase, HaterIndex), Duration);
	PlayWritingSound();
	__NFUN_184__(Duration, HaterPicPad);
	// End:0x99
	if(__NFUN_129__(bGoFast))
	{
		DudeComment = Sound(DynamicLoadObject(string(gs.CurrentHaters[HaterIndex].Comment), Class'Engine.Sound'));
		LongDudeLineTime = int(PlayDudeComment(DudeComment, HaterCommentPad));
		__NFUN_162__(LongDudeLineTime, int(Duration));		
	}
	else
	{
		LongDudeLineTime = int(FastTime);
		Duration = FastTime;
	}
	DelayedGotoState(Duration, 'NewHaters3');
	return;
}
