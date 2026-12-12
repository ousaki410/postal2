Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPawn.CheckForAIScript'
function CheckForAIScript()
{
	local @NULL checkscript;

	// End:0xA2
	if(__NFUN_130__(__NFUN_255__(AIScriptTag, 'None'), __NFUN_255__(AIScriptTag, 'None')))
	{
		// End:0x39
		foreach __NFUN_304__(Class'Engine.AIScript', checkscript, AIScriptTag)
		{
			// End:0x39
			break;			
		}		
		// End:0x58
		if(__NFUN_119__(checkscript, none))
		{
			checkscript.TakeOver(self);			
		}
		else
		{
			__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " CheckForAIScript(): can't find AIScript with tag '"), string(AIScriptTag)), "'"));
		}
	}
	return;
}
