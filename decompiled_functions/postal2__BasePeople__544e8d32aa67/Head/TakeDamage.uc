Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x12B
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		// End:0x37
		if(__NFUN_114__(ThisDamage, Class'BaseFX.ShotGunDamage'))
		{
			CheckDist = 300.0000000;
			bCheckExplode = true;			
		}
		else
		{
			// End:0x7F
			if(__NFUN_132__(__NFUN_132__(__NFUN_258__(ThisDamage, Class'BaseFX.RifleDamage'), __NFUN_114__(ThisDamage, Class'BaseFX.SuperShotgunDamage')), __NFUN_114__(ThisDamage, Class'BaseFX.SuperBulletDamage')))
			{
				CheckDist = 99999.0000000;
				bCheckExplode = true;				
			}
			else
			{
				// End:0xB2
				if(__NFUN_132__(__NFUN_114__(ThisDamage, Class'BaseFX.BulletDamage'), __NFUN_114__(ThisDamage, Class'BaseFX.RifleDamage')))
				{
					CheckDist = 70.0000000;
					bCheckExplode = true;
				}
			}
		}
		// End:0x12B
		if(bCheckExplode)
		{
			Dir = __NFUN_216__(HitLocation, instigatedBy.Location);
			DistToMe = __NFUN_225__(Dir);
			// End:0x12B
			if(__NFUN_176__(DistToMe, CheckDist))
			{
				// End:0x119
				if(__NFUN_119__(MyBody, none))
				{
					MyBody.ExplodeHead(HitLocation, Momentum);					
				}
				else
				{
					PinataStyleExplodeEffects(HitLocation, Momentum);
				}
				return;
			}
		}
	}
	// End:0x311
	if(__NFUN_130__(__NFUN_114__(MyBody, none), __NFUN_177__(Level.TimeSeconds, fTakeDamageDelay)))
	{
		Instigator = instigatedBy;
		__NFUN_113__('None');
		// End:0x198
		if(__NFUN_132__(__NFUN_114__(ThisDamage, Class'BaseFX.ShovelDamage'), __NFUN_114__(ThisDamage, Class'BaseFX.BludgeonDamage')))
		{
			StartPos = Location;
			bBeingShoveled = true;			
		}
		else
		{
			bBeingShoveled = false;
		}
		// End:0x1C7
		if(__NFUN_130__(__NFUN_177__(__NFUN_225__(Momentum), float(0)), __NFUN_151__(Dam, 0)))
		{
			GiveMomentum(Momentum);
		}
		// End:0x210
		if(__NFUN_258__(ThisDamage, Class'BaseFX.BludgeonDamage'))
		{
			// End:0x210
			if(__NFUN_130__(__NFUN_119__(P2Pawn(instigatedBy), none), P2Pawn(instigatedBy).bPlayer))
			{
				PlayerMovedMe = P2Pawn(instigatedBy);
			}
		}
		// End:0x244
		if(__NFUN_258__(ThisDamage, Class'BaseFX.BurnedDamage'))
		{
			CatchOnFire(FPSPawn(instigatedBy), __NFUN_114__(ThisDamage, Class'BaseFX.NapalmDamage'));
			bNoDamageDelay = true;
		}
		// End:0x26B
		if(__NFUN_114__(ThisDamage, Class'BaseFX.ChemDamage'))
		{
			ChemicalInfection(FPSPawn(instigatedBy));
			bNoDamageDelay = true;
		}
		// End:0x2AF
		if(__NFUN_258__(ThisDamage, Class'BaseFX.ExtinguishDamage'))
		{
			// End:0x2AC
			if(WillSteam())
			{
				MyPartFire.TakeDamage(Dam, instigatedBy, HitLocation, Momentum, ThisDamage);
			}			
		}
		else
		{
			// End:0x2EB
			if(__NFUN_130__(Class'Postal2Game.P2Player'.static.BloodMode(), __NFUN_258__(ThisDamage, Class'BaseFX.BloodMakingDamage')))
			{
				__NFUN_278__(Class'Postal2Game.BloodImpactMaker', self,, HitLocation, Rotator(__NFUN_211__(Momentum)));
			}
		}
		// End:0x2F6
		if(bNoDamageDelay)
		{
			return;
		}
		fTakeDamageDelay = __NFUN_174__(Level.TimeSeconds, 0.1000000);
	}
	return;
}
