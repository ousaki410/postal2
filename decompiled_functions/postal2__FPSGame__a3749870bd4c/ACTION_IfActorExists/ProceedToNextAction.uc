Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_IfActorExists.ProceedToNextAction'
function ProceedToNextAction()
{
	local @NULL C;

	// End:0x19
	if(__NFUN_114__(ActorClass, none))
	{
		UseClass = Class'Engine.Actor';		
	}
	else
	{
		UseClass = ActorClass;
	}
	// End:0x46
	foreach C.__NFUN_304__(UseClass, A, ActorTag)
	{
		// End:0x46
		break;		
	}	
	__NFUN_161__(C.ActionNum, 1);
	// End:0x6E
	if(__NFUN_114__(A, none))
	{
		ProceedToSectionEnd(C);
	}
	return;
}
