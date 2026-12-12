Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.RevealErrands2.BeginState'
function BeginState()
{
	local float Duration;

	i = 0;
	J0x07:

	// End:0x7D [Loop If]
	if(__NFUN_150__(i, gs.RevealedErrands.Length))
	{
		// End:0x73
		if(__NFUN_130__(__NFUN_154__(gs.RevealedErrands[i].Day, DayIndex), __NFUN_154__(gs.RevealedErrands[i].Errand, RevealErrand)))
		{
			bEscape = true;
			// [Explicit Break]
			goto J0x7D;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0x7D:

	// End:0x94
	if(bEscape)
	{
		Duration = 0.0000000;		
	}
	else
	{
		// End:0x111
		if(__NFUN_119__(Sprites[__NFUN_146__(ErrandNameBase, RevealErrand)].Tex, none))
		{
			Duration = ErrandNameFadeTime;
			SpriteFadeIn(__NFUN_146__(ErrandNameBase, RevealErrand), Duration);
			PlayWritingSound();
			// End:0x10E
			if(__NFUN_129__(bGoFast))
			{
				Duration = PlayDudeComment(Day.GetErrandStartComment(RevealErrand), ErrandNameCommentPad, Duration);
			}			
		}
		else
		{
			Duration = 0.0000000;
		}
	}
	DelayedGotoState(PreferredTime(Duration), 'RevealErrands3');
	return;
}
