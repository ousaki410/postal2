Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DualCatableWeapon.ShootOffCat'
function ShootOffCat()
{
	local @NULL StartLoc;

	__NFUN_229__(Instigator.Rotation, X, Y, Z);
	StartLoc = GetFireStart(X, Y, Z);
	AdjustedAim = Instigator.AdjustAim(AmmoType, StartLoc, int(__NFUN_171__(float(2), aimerror)));
	X = Vector(AdjustedAim);
	__NFUN_223__(StartLoc, __NFUN_212__(__NFUN_213__(Instigator.CollisionRadius, X), 1.5000000));
	__NFUN_184__(StartLoc.Z, __NFUN_171__(Instigator.CollisionRadius, float(1)));
	// End:0x144
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(Instigator), none)), P2Pawn(Instigator).bPlayer))
	{
		__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.CatsKilled);
	}
	catr = __NFUN_278__(Class'Inventory.CatRocket', Instigator,, StartLoc, Rotator(X));
	// End:0x234
	if(__NFUN_119__(catr, none))
	{
		catr.Instigator = Instigator;
		catr.AddRelativeVelocity(Instigator.Velocity);
		catr.Skins[0] = CatSkin;
		// End:0x1D4
		if(__NFUN_155__(int(BounceCat), 0))
		{
			catr.bDoBounces = true;
		}
		// End:0x234
		if(__NFUN_132__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).CrazyCats()), __NFUN_155__(CrazyCatOnGun, 0)))
		{
			catr.bCrazyCat = true;
			CrazyCatOnGun = 0;
		}
	}
	return;
}
