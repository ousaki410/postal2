Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ACTION_ChangePosition.GetMoveTargetFor'
function GetMoveTargetFor()
{
	local @NULL C;

	// End:0x1F
	if(__NFUN_114__(MyPawn, none))
	{
		MyPawn = C.Pawn;
	}
	// End:0x45
	if(__NFUN_177__(__NFUN_195__(), MoveChance))
	{
		MoveTarget = C.Pawn;
		return MoveTarget;
	}
	// End:0x5E
	if(bFacePath)
	{
		C.ScriptedFocus = none;
	}
	// End:0x85
	if(__NFUN_129__(bDeterminedDestination))
	{
		DestinationTag = DestinationTags[__NFUN_167__(DestinationTags.Length)];
		bDeterminedDestination = true;
	}
	// End:0xC8
	if(__NFUN_130__(__NFUN_255__(DestinationTag, 'None'), __NFUN_255__(DestinationTag, 'None')))
	{
		// End:0xC7
		foreach C.__NFUN_304__(Class'Engine.Actor', MoveTarget, DestinationTag)
		{
			// End:0xC7
			break;			
		}		
	}
	// End:0xF2
	if(__NFUN_119__(AIScript(MoveTarget), none))
	{
		MoveTarget = AIScript(MoveTarget).GetMoveTarget();
	}
	return MoveTarget;
	return;
}
