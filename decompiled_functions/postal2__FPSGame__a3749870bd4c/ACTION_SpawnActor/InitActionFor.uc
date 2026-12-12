Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_SpawnActor.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x55
	if(bOffsetFromScriptedPawn)
	{
		Loc = __NFUN_215__(C.Pawn.Location, LocationOffset);
		Rot = __NFUN_316__(C.Pawn.Rotation, RotationOffset);		
	}
	else
	{
		Loc = __NFUN_215__(C.SequenceScript.Location, LocationOffset);
		Rot = __NFUN_316__(C.SequenceScript.Rotation, RotationOffset);
	}
	A = C.__NFUN_278__(ActorClass,,, Loc, Rot);
	A.Instigator = C.Pawn;
	// End:0x101
	if(__NFUN_255__(ActorTag, 'None'))
	{
		A.Tag = ActorTag;
	}
	// End:0x124
	if(__NFUN_255__(ActorEvent, 'None'))
	{
		A.Event = ActorEvent;
	}
	return false;
	return;
}
