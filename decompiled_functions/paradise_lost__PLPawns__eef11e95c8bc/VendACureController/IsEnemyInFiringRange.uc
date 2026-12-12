Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.IsEnemyInFiringRange'
function IsEnemyInFiringRange()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Enemy, none))
	{
		return false;
	}
	projStart = __NFUN_215__(Pawn.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, UrineFireOffset));
	return __NFUN_130__(Class'Postal2Extras.P2EMath'.static.CanHitTarget(projStart, Enemy.Location, UrineProjectileSpeed, Pawn.PhysicsVolume.Gravity.Z), __NFUN_548__(Enemy.Location, projStart));
	return;
}
