Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLZombieController.ProtestToTarget.SetActorTarget'
function SetActorTarget()
{
	local @NULL Dest;

	// End:0x48
	if(__NFUN_119__(LoopPoint(Dest), none))
	{
		MoveTarget = Dest;
		// End:0x31
		if(__NFUN_129__(bDontSetFocus))
		{
			Focus = MoveTarget;
		}
		UseEndRadius = MoveTarget.CollisionRadius;		
	}
	else
	{
		SetActorTarget(Dest, bStrictCheck);
	}
	return;
}
