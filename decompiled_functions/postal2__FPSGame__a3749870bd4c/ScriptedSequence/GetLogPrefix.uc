Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedSequence.GetLogPrefix'
function GetLogPrefix()
{
	local @NULL C;

	// End:0x27
	if(__NFUN_114__(C, none))
	{
		return __NFUN_112__(__NFUN_112__(__NFUN_168__(string(self), "("), string(Tag)), "): ");		
	}
	else
	{
		// End:0x68
		if(__NFUN_119__(ScriptedTriggerController(C), none))
		{
			return __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__(string(C), "Script="), string(self)), " ("), string(Tag)), "): ");			
		}
		else
		{
			return __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__(string(C), "Script="), string(self)), " ("), string(Tag)), ") Pawn="), string(C.Pawn)), ": ");
		}
	}
	return;
}
