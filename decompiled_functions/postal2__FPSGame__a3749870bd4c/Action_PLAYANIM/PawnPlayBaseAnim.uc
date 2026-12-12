Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.Action_PLAYANIM.PawnPlayBaseAnim'
function PawnPlayBaseAnim()
{
	local @NULL C;

	// End:0x22
	if(__NFUN_132__(__NFUN_254__(BaseAnim, 'None'), __NFUN_254__(BaseAnim, 'None')))
	{
		return false;
	}
	C.bControlAnimations = true;
	// End:0x6B
	if(bFirstPlay)
	{
		FPSPawn(C.Pawn).ActionPlayAnim(BaseAnim, AnimRate, BlendInTime);		
	}
	else
	{
		// End:0xB4
		if(__NFUN_132__(bLoopAnim, __NFUN_151__(C.AnimsRemaining, 0)))
		{
			FPSPawn(C.Pawn).ActionLoopAnim(BaseAnim, AnimRate);			
		}
		else
		{
			return false;
		}
	}
	return true;
	return;
}
