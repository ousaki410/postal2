Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.step2'
exec function step2()
{
	local @NULL P;

	// End:0xAF
	foreach Outer.__NFUN_313__(Class'BasePeople.AWPerson', P)
	{
		// End:0xAE
		if(__NFUN_132__(__NFUN_114__(P.Controller, none), __NFUN_114__(PlayerController(P.Controller), none)))
		{
			Momentum = __NFUN_252__();
			Momentum.Z = __NFUN_171__(__NFUN_195__(), float(2));
			__NFUN_221__(Momentum, Class'Inventory.FootAmmoInv'.default.MomentumHitMag);
			P.TakeDamage(1, Outer.Pawn, P.Location, Momentum, Class'BaseFX.KickingDamage');
		}		
	}	
	return;
}
