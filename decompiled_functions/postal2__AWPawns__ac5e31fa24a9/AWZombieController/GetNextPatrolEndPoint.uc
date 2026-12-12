Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.GetNextPatrolEndPoint'
function GetNextPatrolEndPoint()
{
	local @NULL ReturnValue;

	currI = ZPawn.PatrolI;
	__NFUN_165__(ZPawn.PatrolI);
	// End:0x56
	if(__NFUN_153__(ZPawn.PatrolI, ZPawn.PatrolNodes.Length))
	{
		ZPawn.PatrolI = 0;
	}
	return ZPawn.PatrolNodes[currI];
	return;
}
