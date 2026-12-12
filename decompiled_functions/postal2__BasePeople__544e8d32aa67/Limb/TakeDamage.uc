Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Limb.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x0B
	if(bTakeDamageTimer)
	{
		return;
	}
	// End:0xED
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		// End:0x60
		if(__NFUN_132__(__NFUN_258__(ThisDamage, Class'BaseFX.MacheteDamage'), __NFUN_258__(ThisDamage, Class'BaseFX.ScytheDamage')))
		{
			// End:0x52
			if(CutInHalf(instigatedBy))
			{
				return;				
			}
			else
			{
				ThisDamage = Class'BaseFX.CuttingDamage';
			}			
		}
		else
		{
			// End:0x93
			if(__NFUN_132__(__NFUN_114__(ThisDamage, Class'BaseFX.ShotGunDamage'), __NFUN_114__(ThisDamage, Class'BaseFX.SuperShotgunDamage')))
			{
				CheckDist = 200.0000000;
				bCheckExplode = true;
			}
			// End:0xED
			if(bCheckExplode)
			{
				Dir = __NFUN_216__(HitLocation, instigatedBy.Location);
				DistToMe = __NFUN_225__(Dir);
				// End:0xED
				if(__NFUN_176__(DistToMe, CheckDist))
				{
					ExplodeLimb(HitLocation, vect(0.0000000, 0.0000000, 0.0000000));
					return;
				}
			}
		}
	}
	Instigator = instigatedBy;
	__NFUN_113__('BouncingAround', 'DoDissolve');
	// End:0x12B
	if(__NFUN_130__(__NFUN_177__(__NFUN_225__(Momentum), float(0)), __NFUN_151__(Damage, 0)))
	{
		GiveMomentum(Momentum);
	}
	MultiplayerSetupDestruction();
	// End:0x17A
	if(__NFUN_258__(ThisDamage, Class'BaseFX.BludgeonDamage'))
	{
		// End:0x17A
		if(__NFUN_130__(__NFUN_119__(P2Pawn(instigatedBy), none), P2Pawn(instigatedBy).bPlayer))
		{
			PlayerMovedMe = P2Pawn(instigatedBy);
		}
	}
	// End:0x1A8
	if(__NFUN_258__(ThisDamage, Class'BaseFX.BurnedDamage'))
	{
		CatchOnFire(FPSPawn(instigatedBy), __NFUN_114__(ThisDamage, Class'BaseFX.NapalmDamage'));
		return;
	}
	// End:0x1C9
	if(__NFUN_114__(ThisDamage, Class'BaseFX.ChemDamage'))
	{
		ChemicalInfection(FPSPawn(instigatedBy));
		return;
	}
	// End:0x20D
	if(__NFUN_258__(ThisDamage, Class'BaseFX.ExtinguishDamage'))
	{
		// End:0x20A
		if(WillSteam())
		{
			MyPartFire.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, ThisDamage);
		}		
	}
	else
	{
		// End:0x2A4
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(__NFUN_258__(ThisDamage, Class'BaseFX.BulletDamage')), __NFUN_129__(__NFUN_258__(ThisDamage, Class'BaseFX.AnthDamage'))), __NFUN_129__(__NFUN_258__(ThisDamage, Class'BaseFX.ElectricalDamage'))))
		{
			// End:0x263
			if(__NFUN_258__(ThisDamage, Class'BaseFX.ExplodedDamage'))
			{
				__NFUN_159__(Damage, TakesExploded);
			}
			// End:0x296
			if(__NFUN_258__(ThisDamage, Class'BaseFX.CuttingDamage'))
			{
				usedam = __NFUN_145__(Damage, 2);
				Damage = __NFUN_146__(__NFUN_167__(usedam), usedam);
			}
			__NFUN_185__(Health, float(Damage));
		}
		// End:0x2CE
		if(__NFUN_178__(Health, float(0)))
		{
			ExplodeLimb(HitLocation, vect(0.0000000, 0.0000000, 0.0000000));
			return;			
		}
		else
		{
			// End:0x30A
			if(__NFUN_130__(Class'Postal2Game.P2Player'.static.BloodMode(), __NFUN_258__(ThisDamage, Class'BaseFX.BloodMakingDamage')))
			{
				__NFUN_278__(Class'Postal2Game.BloodImpactMaker', self,, Location, Rotator(__NFUN_211__(Momentum)));
			}
		}
	}
	bTakeDamageTimer = true;
	__NFUN_280__(0.1000000, false);
	return;
}
