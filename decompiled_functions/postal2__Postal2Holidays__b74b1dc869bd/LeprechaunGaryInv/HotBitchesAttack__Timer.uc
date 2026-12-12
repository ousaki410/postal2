Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunGaryInv.HotBitchesAttack.Timer'
function Timer()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x73 [Loop If]
	if(__NFUN_150__(i, HotBitches.Length))
	{
		BitchController = DogController(HotBitches[i].Controller);
		// End:0x69
		if(__NFUN_119__(BitchController, none))
		{
			BitchController.SetToAttackPlayer(FPSPawn(Owner));
			BitchController.GotoNextState();
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	UsedUp();
	return;
}
