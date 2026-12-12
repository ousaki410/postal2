Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_MoveToPoint.GetMoveTargetFor'
function GetMoveTargetFor()
{
	local @NULL C;

	// End:0x11
	if(__NFUN_119__(MoveTarget, none))
	{
		return MoveTarget;
	}
	MoveTarget = C.SequenceScript.GetMoveTarget();
	// End:0x72
	if(__NFUN_130__(__NFUN_255__(DestinationTag, 'None'), __NFUN_255__(DestinationTag, 'None')))
	{
		// End:0x71
		foreach C.__NFUN_304__(Class'Engine.Actor', MoveTarget, DestinationTag)
		{
			// End:0x71
			break;			
		}		
	}
	// End:0x9C
	if(__NFUN_119__(AIScript(MoveTarget), none))
	{
		MoveTarget = AIScript(MoveTarget).GetMoveTarget();
	}
	return MoveTarget;
	return;
}
