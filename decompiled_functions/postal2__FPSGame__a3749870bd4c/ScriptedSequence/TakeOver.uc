Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedSequence.TakeOver'
function TakeOver()
{
	local @NULL P;

	C = __NFUN_278__(ScriptControllerClass);
	C.PendingController = P.Controller;
	// End:0x57
	if(__NFUN_119__(C.PendingController, none))
	{
		C.PendingController.PendingStasis();
	}
	// End:0xDF
	if(__NFUN_130__(__NFUN_129__(FPSGameInfo(Level.Game).bIsValid), bRequiresValidGameInfo))
	{
		__NFUN_232__(__NFUN_112__(GetLogPrefix(C), "starting without valid GameInfo even though one or more actions require it"));
	}
	// End:0x13B
	if(bLoggingEnabled)
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(GetLogPrefix(C), "TakeOver() Pawn="), string(P)), " PendingController="), string(C.PendingController)));
	}
	C.MyScript = self;
	C.TakeControlOf(P);
	C.SetNewScript(self);
	return;
}
