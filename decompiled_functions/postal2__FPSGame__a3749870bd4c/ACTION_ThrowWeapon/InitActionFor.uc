Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_ThrowWeapon.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x35
	if(__NFUN_132__(__NFUN_114__(C.Pawn, none), __NFUN_114__(C.Pawn.Weapon, none)))
	{
		return false;
	}
	// End:0x9C
	if(__NFUN_217__(WeaponVelocity, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		WeaponVelocity = __NFUN_215__(__NFUN_215__(C.Pawn.Velocity, vect(0.0000000, 0.0000000, 250.0000000)), __NFUN_213__(float(300), Vector(C.Pawn.Rotation)));
	}
	C.Pawn.TossWeapon(WeaponVelocity);
	return false;
	return;
}
