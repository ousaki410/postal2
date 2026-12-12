Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.PlayHit'
function PlayHit()
{
	local float Damage;

	// End:0x32
	if(__NFUN_130__(__NFUN_130__(__NFUN_178__(Damage, float(0)), __NFUN_119__(Controller, none)), __NFUN_129__(Controller.bGodMode)))
	{
		return;
	}
	// End:0x98
	if(__NFUN_258__(DamageType, Class'BaseFX.BloodMakingDamage'))
	{
		// End:0x60
		if(bIsAutomaton)
		{
			SparkHit(HitLocation, Momentum, 0);			
		}
		else
		{
			// End:0x85
			if(Class'Postal2Game.P2Player'.static.BloodMode())
			{
				BloodHit(HitLocation, Momentum);				
			}
			else
			{
				DustHit(HitLocation, Momentum);
			}
		}		
	}
	else
	{
		// End:0xBA
		if(__NFUN_114__(DamageType, Class'BaseFX.BodyDamage'))
		{
			DustHit(HitLocation, Momentum);			
		}
		else
		{
			// End:0xF3
			if(__NFUN_130__(__NFUN_114__(DamageType, Class'BaseFX.ElectricalDamage'), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
			{
				ElectricalHit();
			}
		}
	}
	// End:0x13D
	if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastPainTime), 0.1000000))
	{
		PlayTakeHit(HitLocation, int(Damage), DamageType);
		LastPainTime = Level.TimeSeconds;
	}
	bReceivedHeadShot = false;
	return;
}
