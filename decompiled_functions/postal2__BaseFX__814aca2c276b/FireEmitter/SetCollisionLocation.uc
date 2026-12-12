Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.FireEmitter.SetCollisionLocation'
function SetCollisionLocation()
{
	local @NULL SurfaceNormal;

	CollisionLocation = __NFUN_215__(Location, __NFUN_213__(DamageDistMag, SurfaceNormal));
	return;
}
