Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.ChunkUp'
simulated function ChunkUp()
{
	local int Damage;

	bChunkedUp = true;
	// End:0x4B
	if(__NFUN_119__(Controller, none))
	{
		// End:0x38
		if(Controller.bIsPlayer)
		{
			Controller.PawnDied(self);			
		}
		else
		{
			Controller.__NFUN_279__();
			Controller = none;
		}
	}
	// End:0x91
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		Exp = __NFUN_278__(GibsClass,,, Location);
		Exp.FitToNormal(vect(0.0000000, 0.0000000, 1.0000000));		
	}
	else
	{
		DustHit(Location, Velocity);
	}
	__NFUN_279__();
	return;
}
