Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleProjectile.Moving.TellNPCs'
function TellNPCs()
{
	local @NULL Other;

	// End:0xA5
	if(__NFUN_119__(Pawn(Other), none))
	{
		// End:0x62
		if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), __NFUN_119__(FPSPawn(Other), none)))
		{
			P2Player(Instigator.Controller).Enemy = FPSPawn(Other);
		}
		PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, FPSPawn(Owner), FPSPawn(Other), PawnHitMarkerMade.default.CollisionRadius, HitLocation);		
	}
	else
	{
		BulletHitMarkerMade.static.NotifyControllersStatic(Level, BulletHitMarkerMade, FPSPawn(Owner), none, BulletHitMarkerMade.default.CollisionRadius, HitLocation);
	}
	return;
}
