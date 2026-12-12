Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedController.Scripting.AnimEnd'
function AnimEnd()
{
	local int Channel;

	// End:0x1F
	if(CurrentAction.CompleteOnAnim(Channel))
	{
		CompleteAction();
		return;
	}
	// End:0x56
	if(__NFUN_154__(Channel, 0))
	{
		// End:0x53
		if(__NFUN_132__(__NFUN_114__(CurrentAnimation, none), __NFUN_129__(CurrentAnimation.PawnPlayBaseAnim(self, false))))
		{
			ClearAnimation();
		}		
	}
	else
	{
		Pawn.AnimEnd(Channel);
	}
	return;
}
