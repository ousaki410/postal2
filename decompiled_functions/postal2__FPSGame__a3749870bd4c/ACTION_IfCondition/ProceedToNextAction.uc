Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_IfCondition.ProceedToNextAction'
function ProceedToNextAction()
{
	local @NULL C;

	// End:0x3F
	if(__NFUN_130__(__NFUN_114__(t, none), __NFUN_255__(TriggeredConditionTag, 'None')))
	{
		// End:0x3E
		foreach C.__NFUN_304__(Class'FPSGame.TriggeredCondition', t, TriggeredConditionTag)
		{
			// End:0x3E
			break;			
		}		
	}
	__NFUN_161__(C.ActionNum, 1);
	// End:0x6F
	if(__NFUN_129__(t.bEnabled))
	{
		ProceedToSectionEnd(C);
	}
	return;
}
