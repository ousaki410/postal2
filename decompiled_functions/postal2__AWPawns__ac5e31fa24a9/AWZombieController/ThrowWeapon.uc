Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.ThrowWeapon'
function ThrowWeapon()
{
	// End:0x35
	if(__NFUN_132__(__NFUN_114__(ZPawn.Weapon, none), __NFUN_129__(ZPawn.Weapon.bCanThrow)))
	{
		return;
	}
	ZPawn.WeapChangeDist = 0.0000000;
	ZPawn.Weapon.bTossedOut = true;
	ZPawn.TossWeapon(__NFUN_215__(__NFUN_212__(Vector(Rotation), float(500)), vect(0.0000000, 0.0000000, 220.0000000)));
	return;
}
