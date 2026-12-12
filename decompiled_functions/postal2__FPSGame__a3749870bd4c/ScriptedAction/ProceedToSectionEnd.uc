Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedAction.ProceedToSectionEnd'
function ProceedToSectionEnd()
{
	local @NULL C;

	J0x00:
	// End:0xAD [Loop If]
	if(__NFUN_150__(C.ActionNum, C.SequenceScript.Actions.Length))
	{
		A = C.SequenceScript.Actions[C.ActionNum];
		// End:0x73
		if(A.StartsSection())
		{
			__NFUN_165__(Nesting);			
		}
		else
		{
			// End:0x99
			if(A.EndsSection())
			{
				__NFUN_166__(Nesting);
				// End:0x99
				if(__NFUN_150__(Nesting, 0))
				{
					return;
				}
			}
		}
		__NFUN_161__(C.ActionNum, 1);
		// [Loop Continue]
		goto J0x00;
	}
	return;
}
