Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWElephantPawn.PlayHit'
function PlayHit()
{
	local float Damage;

	// End:0x32
	if(__NFUN_130__(__NFUN_130__(__NFUN_178__(Damage, float(0)), __NFUN_119__(Controller, none)), __NFUN_129__(Controller.bGodMode)))
	{
		return;
	}
	// End:0xDA
	if(__NFUN_258__(DamageType, Class'BaseFX.BloodMakingDamage'))
	{
		// End:0x94
		if(__NFUN_177__(Damage, float(0)))
		{
			// End:0x94
			if(Class'Postal2Game.P2Player'.static.BloodMode())
			{
				// End:0x84
				if(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage'))
				{
					BloodSpray(HitLocation, Momentum);					
				}
				else
				{
					BloodHit(HitLocation, Momentum);
				}
			}
		}
		// End:0xDA
		if(__NFUN_152__(Health, 0))
		{
			// End:0xD8
			if(__NFUN_130__(PhysicsVolume.bDestructive, __NFUN_119__(PhysicsVolume.ExitActor, none)))
			{
				__NFUN_278__(PhysicsVolume.ExitActor);
			}
			return;
		}
	}
	// End:0x124
	if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastPainTime), 0.1000000))
	{
		PlayTakeHit(HitLocation, int(Damage), DamageType);
		LastPainTime = Level.TimeSeconds;
	}
	return;
}
