Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.Dying.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x16
	if(__NFUN_132__(bPendingDelete, bDeleteMe))
	{
		return;
	}
	// End:0x20C
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
	{
		// End:0x1A1
		if(__NFUN_130__(Class'Postal2Game.P2Player'.static.BloodMode(), __NFUN_114__(P2Player(Controller), none)))
		{
			// End:0xAB
			if(__NFUN_258__(DamageType, Class'BaseFX.MacheteDamage'))
			{
				bUseSuper = __NFUN_129__(HandleSever(instigatedBy, Momentum, DamageType, -2, Damage, HitLocation));				
			}
			else
			{
				// End:0xE6
				if(__NFUN_258__(DamageType, Class'BaseFX.SledgeDamage'))
				{
					bUseSuper = __NFUN_129__(HandleSledge(instigatedBy, Momentum, DamageType, Damage, HitLocation));					
				}
				else
				{
					// End:0x121
					if(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage'))
					{
						bUseSuper = __NFUN_129__(HandleScythe(instigatedBy, Momentum, DamageType, Damage, HitLocation));						
					}
					else
					{
						// End:0x177
						if(__NFUN_258__(DamageType, Class'BaseFX.SuperRifleDamage'))
						{
							HandleBulletSever(instigatedBy, Momentum, DamageType, -2, Damage, HitLocation);
							super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);							
						}
						else
						{
							bUseSuper = true;
						}
					}
				}
			}
			// End:0x1A1
			if(__NFUN_258__(DamageType, Class'BaseFX.CuttingDamage'))
			{
				__NFUN_264__(FleshHit,,,,, GetRandPitch());
			}
		}
		// End:0x20C
		if(bUseSuper)
		{
			// End:0x1ED
			if(__NFUN_130__(Class'Postal2Game.P2Player'.static.BloodMode(), __NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage')))
			{
				HandleExplosionDead(Damage, instigatedBy, HitLocation, Momentum, DamageType);
			}
			super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
		}
	}
	return;
}
