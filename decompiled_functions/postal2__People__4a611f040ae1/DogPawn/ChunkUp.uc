Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.DogPawn.ChunkUp'
simulated function ChunkUp()
{
	local int Damage;

	bChunkedUp = true;
	// End:0x75
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		Exp = __NFUN_278__(Class'FX.CatExplosion',,, Location);
		// End:0x72
		if(__NFUN_119__(Exp, none))
		{
			Exp.ReduceMagBasedOnProx(Location, __NFUN_174__(1.0000000, __NFUN_195__()));
			Exp.__NFUN_264__(ExplodeSound,,,,, GetRandPitch());
		}		
	}
	else
	{
		__NFUN_278__(Class'FX.RocketSmokePuff',,, Location);
	}
	super.ChunkUp(Damage);
	__NFUN_279__();
	return;
}
