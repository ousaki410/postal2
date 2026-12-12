Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeaponPawnController.ShouldAbandonEnemy'
function ShouldAbandonEnemy()
{
	local bool ReturnValue;

	// End:0x0B
	if(bTargetPlayerImmediately)
	{
		return false;
	}
	// End:0x18
	if(__NFUN_114__(Enemy, none))
	{
		return true;
	}
	return __NFUN_177__(__NFUN_225__(__NFUN_216__(Enemy.Location, Pawn.Location)), EnemyAbandonRadius);
	return;
}
