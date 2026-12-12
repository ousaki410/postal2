Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.step1'
exec function step1()
{
	local @NULL P;

	// End:0x15B
	foreach Outer.__NFUN_313__(Class'BasePeople.AWPerson', P)
	{
		// End:0x15A
		if(__NFUN_132__(__NFUN_114__(P.Controller, none), __NFUN_114__(PlayerController(P.Controller), none)))
		{
			i = __NFUN_147__(1, i);
			// End:0x15A
			if(__NFUN_154__(i, 1))
			{
				Momentum = __NFUN_252__();
				Momentum.Z = __NFUN_171__(__NFUN_195__(), float(2));
				__NFUN_221__(Momentum, Class'Inventory.FootAmmoInv'.default.MomentumHitMag);
				// End:0x129
				if(__NFUN_130__(__NFUN_130__(__NFUN_129__(P.bMissingBottomHalf), __NFUN_129__(P.bMissingTopHalf)), __NFUN_119__(P.myHead, none)))
				{
					P.BlowOffHeadAndLimbs(Outer.Pawn, Momentum, Damage);
					P.ChopInHalf(Outer.Pawn, Class'BaseFX.ScytheDamage', Momentum, Damage, HitLocation);
				}
				P.TakeDamage(Damage, Outer.Pawn, HitLocation, Momentum, Class'Engine.Crushed');
			}
		}		
	}	
	return;
}
