Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.FireTorsoEmitter.SetPawns'
function SetPawns()
{
	local @NULL CheckP;

	MyPawn = CheckP;
	MyPawn.MyBodyFire = self;
	// End:0x4C
	if(__NFUN_152__(MyPawn.Health, 0))
	{
		bAlreadyDead = true;
		SetupLifetime(__NFUN_172__(default.LifeSpan, 3.0000000));		
	}
	else
	{
		// End:0xA7
		if(__NFUN_130__(__NFUN_119__(P2Pawn(MyPawn), none), P2Pawn(MyPawn).bPlayer))
		{
			SetupLifetime(__NFUN_172__(default.LifeSpan, 2.5000000));
			Damage = __NFUN_171__(2.5000000, default.Damage);
			Health = 10.0000000;			
		}
		else
		{
			// End:0xF3
			if(__NFUN_132__(__NFUN_114__(P2Pawn(MyPawn), none), __NFUN_180__(P2Pawn(MyPawn).TakesOnFireDamage, 1.0000000)))
			{
				Damage = __NFUN_172__(float(MyPawn.Health), default.LifeSpan);
			}
		}
	}
	Instigator = Doer;
	// End:0x133
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
	{
		__NFUN_272__(none);
	}
	return;
}
