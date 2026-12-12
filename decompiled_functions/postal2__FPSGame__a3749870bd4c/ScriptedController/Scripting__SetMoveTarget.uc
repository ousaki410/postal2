Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedController.Scripting.SetMoveTarget'
function SetMoveTarget()
{
	local @NULL NextMoveTarget;

	Focus = ScriptedFocus;
	NextMoveTarget = CurrentAction.GetMoveTargetFor(self);
	// End:0x35
	if(__NFUN_114__(NextMoveTarget, none))
	{
		__NFUN_113__('Broken');
		return;
	}
	// End:0x4B
	if(__NFUN_114__(Focus, none))
	{
		Focus = NextMoveTarget;
	}
	MoveTarget = NextMoveTarget;
	// End:0xE3
	if(__NFUN_129__(__NFUN_520__(MoveTarget)))
	{
		MoveTarget = __NFUN_517__(MoveTarget);
		// End:0xC9
		if(__NFUN_114__(MoveTarget, none))
		{
			__NFUN_232__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(self), "SetMoveTarget"), string(MoveTarget)), "FAILED - No path - Aborting script"));
			AbortScript();
			return;
		}
		// End:0xE3
		if(__NFUN_114__(Focus, NextMoveTarget))
		{
			Focus = MoveTarget;
		}
	}
	return;
}
