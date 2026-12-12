Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.RevealErrands5.BeginState'
function BeginState()
{
	local float Duration;

	// End:0x48
	if(__NFUN_130__(__NFUN_119__(Sprites[__NFUN_146__(ErrandLocBase, RevealErrand)].Tex, none), Day.IsLocationTexActive(RevealErrand)))
	{
		SpriteTurnOn(__NFUN_146__(ErrandLocBase, RevealErrand));
	}
	i = gs.RevealedErrands.Length;
	gs.RevealedErrands.Insert(i, 1);
	gs.RevealedErrands[i].Day = DayIndex;
	gs.RevealedErrands[i].Errand = RevealErrand;
	__NFUN_165__(RevealCount);
	RevealErrand = FindUnrevealedErrand(RevealErrand);
	// End:0xF0
	if(__NFUN_155__(RevealErrand, -1))
	{
		DelayedGotoState(PreferredTime(ErrandBetweenTime), 'RevealErrands2');		
	}
	else
	{
		// End:0x120
		if(__NFUN_122__(PostRevealSendToURL, ""))
		{
			// End:0x10D
			if(bUnpauseAfterReaveal)
			{
				bDontPauseGame = false;
			}
			DelayedGotoState(0.2000000, 'RevealErrandsFinish');			
		}
		else
		{
			DelayedGotoState(PreferredTime(2.0000000), 'RevealSendPlayer');
		}
	}
	return;
}
