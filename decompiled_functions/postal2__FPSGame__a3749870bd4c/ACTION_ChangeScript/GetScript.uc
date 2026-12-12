Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_ChangeScript.GetScript'
function GetScript()
{
	local @NULL S;

	// End:0x83
	if(__NFUN_130__(__NFUN_114__(NextScript, none), __NFUN_255__(NextScriptTag, 'None')))
	{
		// End:0x3E
		foreach S.__NFUN_313__(Class'FPSGame.ScriptedSequence', NextScript, NextScriptTag)
		{
			// End:0x3E
			break;			
		}		
		// End:0x83
		if(__NFUN_114__(NextScript, none))
		{
			__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__("No Next script found for ", string(self)), " in "), string(S)));
			return S;
		}
	}
	return NextScript;
	return;
}
