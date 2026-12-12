Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShockerWeapon.DrawMuzzleFlash'
simulated function DrawMuzzleFlash()
{
	local @NULL Canvas;

	MuzzleScale = __NFUN_171__(__NFUN_195__(), 0.0750000);
	FlashOffsetX = __NFUN_174__(__NFUN_174__(__NFUN_169__(__NFUN_172__(MuzzleScale, float(64))), default.FlashOffsetX), __NFUN_172__(Instigator.WalkBob.X, float(1024)));
	FlashOffsetY = __NFUN_174__(__NFUN_174__(__NFUN_169__(__NFUN_172__(MuzzleScale, float(64))), default.FlashOffsetY), __NFUN_172__(Instigator.WalkBob.Y, float(1024)));
	__NFUN_184__(MuzzleScale, default.MuzzleScale);
	super(Weapon).DrawMuzzleFlash(Canvas);
	return;
}
