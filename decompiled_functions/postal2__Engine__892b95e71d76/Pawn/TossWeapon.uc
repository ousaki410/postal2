Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.TossWeapon'
function TossWeapon()
{
	local @NULL TossVel;

	Weapon.Velocity = TossVel;
	__NFUN_229__(Rotation, X, Y, Z);
	Weapon.DropFrom(__NFUN_215__(__NFUN_215__(Location, __NFUN_213__(__NFUN_171__(0.8000000, CollisionRadius), X)), __NFUN_213__(__NFUN_171__(__NFUN_169__(0.5000000), CollisionRadius), Y)));
	return;
}
