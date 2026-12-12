Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedController.Scripting.UnPossess'
function UnPossess()
{
	// End:0xAE
	if(__NFUN_119__(Pawn, none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__(string(self), "Scripting.Unpossess(): Pawn="), string(Pawn)), " PendingController="), string(PendingController)));
		Pawn.UnPossessed();
		// End:0xAE
		if(__NFUN_130__(__NFUN_119__(PendingController, none), __NFUN_151__(Pawn.Health, 0)))
		{
			PendingController.bStasis = false;
			PendingController.Possess(Pawn);
		}
	}
	Pawn = none;
	PendingController = none;
	__NFUN_113__('DestroySoon');
	return;
}
