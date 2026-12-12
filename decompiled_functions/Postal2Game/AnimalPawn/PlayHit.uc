Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalPawn.PlayHit'
function PlayHit()
{
	local float Damage;

	// End:0x32
	if(__NFUN_130__(__NFUN_130__(__NFUN_178__(Damage, float(0)), __NFUN_119__(Controller, none)), __NFUN_129__(Controller.bGodMode)))
	{
		return;
	}
	// End:0xB7
	if(__NFUN_258__(DamageType, Class'BaseFX.BloodMakingDamage'))
	{
		// End:0x71
		if(__NFUN_177__(Damage, float(0)))
		{
			// End:0x71
			if(Class'Postal2Game.P2Player'.static.BloodMode())
			{
				BloodHit(HitLocation, Momentum);
			}
		}
		// End:0xB7
		if(__NFUN_152__(Health, 0))
		{
			// End:0xB5
			if(__NFUN_130__(PhysicsVolume.bDestructive, __NFUN_119__(PhysicsVolume.ExitActor, none)))
			{
				__NFUN_278__(PhysicsVolume.ExitActor);
			}
			return;
		}
	}
	// End:0x101
	if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastPainTime), 0.1000000))
	{
		PlayTakeHit(HitLocation, int(Damage), DamageType);
		LastPainTime = Level.TimeSeconds;
	}
	return;
}
