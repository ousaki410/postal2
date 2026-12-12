Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CatRocket.Flying.BloodHit'
function BloodHit()
{
	local @NULL BloodHitLocation;

	Dir = __NFUN_216__(BloodHitLocation, Location);
	Dir = __NFUN_226__(__NFUN_216__(BloodHitLocation, Location));
	BloodOffset = __NFUN_213__(__NFUN_171__(0.2000000, CollisionRadius), Dir);
	BloodOffset.Z = __NFUN_171__(BloodOffset.Z, 0.7500000);
	__NFUN_278__(Class'Postal2Game.BloodImpactMaker', self,, __NFUN_215__(BloodHitLocation, BloodOffset), Rotator(Dir));
	return;
}
