Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.ProjectileFire'
function ProjectileFire()
{
	local @NULL Start;

	Owner.__NFUN_512__(1.0000000);
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	Start = GetFireStart(X, Y, Z);
	AdjustedAim = Instigator.AdjustAim(AmmoType, Start, int(aimerror));
	AmmoType.SpawnProjectile(Start, AdjustedAim);
	return;
}
