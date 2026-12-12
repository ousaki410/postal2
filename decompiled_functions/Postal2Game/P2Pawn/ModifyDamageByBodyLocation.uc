Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.ModifyDamageByBodyLocation'
function ModifyDamageByBodyLocation()
{
	local int Damage;

	// End:0x21
	if(__NFUN_130__(__NFUN_119__(Controller, none), Controller.bGodMode))
	{
		return 0;
	}
	// End:0xA9
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(instigatedBy, none), __NFUN_114__(instigatedBy.Controller, none)), __NFUN_130__(__NFUN_130__(__NFUN_130__(IsPlayerPawn(), instigatedBy.IsPlayerPawn()), __NFUN_119__(PlayerReplicationInfo.Team, none)), __NFUN_114__(PlayerReplicationInfo.Team, instigatedBy.PlayerReplicationInfo.Team))))
	{
		return Damage;
	}
	XYdir = __NFUN_216__(HitLocation, instigatedBy.Location);
	XYdir.Z = 0.0000000;
	// End:0x10B
	if(HandleSpecialShots(Damage, HitLocation, Momentum, ThisDamage, XYdir, instigatedBy, returnDamage, HeadShot))
	{
		return returnDamage;
	}
	// End:0x41A
	if(__NFUN_258__(ThisDamage, Class'BaseFX.BulletDamage'))
	{
		// End:0x17F
		if(__NFUN_114__(ThisDamage, Class'BaseFX.MachineGunDamage'))
		{
			// End:0x169
			if(__NFUN_180__(TakesMachinegunDamage, float(0)))
			{
				SparkHit(HitLocation, Momentum, 1);
				DustHit(HitLocation, Momentum);
				returnDamage = 0;
				return returnDamage;				
			}
			else
			{
				Damage = int(__NFUN_171__(TakesMachinegunDamage, float(Damage)));
			}
		}
		// End:0x1A9
		if(__NFUN_130__(IsMPHeadshot(HitLocation), Class'BaseFX.EffectMaker'.default.bSTPBloodFX))
		{
			bReceivedHeadShot = true;
		}
		Damage = int(__NFUN_171__(FPSPawn(instigatedBy).DamageMult, float(Damage)));
		// End:0x23F
		if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer)), IsMPHeadshot(HitLocation)))
		{
			returnDamage = P2Pawn(instigatedBy).GetHeadShotDamageMP(ThisDamage, Damage);
			bReceivedHeadShot = true;			
		}
		else
		{
			Momentum = __NFUN_216__(HitLocation, Location);
			Momentum.Z = 0.0000000;
			Momentum = __NFUN_226__(Momentum);
			XYdir = __NFUN_226__(XYdir);
			dotcheck = __NFUN_219__(XYdir, Momentum);
			returnDamage = int(__NFUN_171__(float(Damage), __NFUN_186__(dotcheck)));
		}
		// End:0x39B
		if(P2GameInfoSingle(Level.Game).xManager.bSPHeadshots)
		{
			// End:0x39B
			if(IsMPHeadshot(HitLocation))
			{
				// End:0x317
				if(__NFUN_129__(Controller.bIsPlayer))
				{
					returnDamage = P2Pawn(instigatedBy).GetHeadShotDamageMP(ThisDamage, Damage);					
				}
				else
				{
					diffoffset = P2GameInfo(Level.Game).GetDifficultyOffset();
					critprc = 0.2500000;
					// End:0x36B
					if(__NFUN_177__(diffoffset, float(0)))
					{
						critprc = __NFUN_174__(critprc, __NFUN_171__(0.0500000, diffoffset));
					}
					// End:0x39B
					if(__NFUN_176__(__NFUN_195__(), critprc))
					{
						returnDamage = P2Pawn(instigatedBy).GetHeadShotDamageMP(ThisDamage, Damage);
					}
				}
			}
		}
		// End:0x3B5
		if(__NFUN_150__(returnDamage, OneUnitInHealth))
		{
			returnDamage = OneUnitInHealth;
		}
		// End:0x411
		if(__NFUN_258__(ThisDamage, Class'BaseFX.SuperBulletDamage'))
		{
			// End:0x411
			if(__NFUN_130__(__NFUN_130__(IsMPHeadshot(HitLocation), __NFUN_153__(returnDamage, Health)), bHeadCanComeOff))
			{
				// End:0x411
				if(Class'Postal2Game.P2Player'.static.BloodMode())
				{
					ExplodeHead(HitLocation, Momentum);
				}
			}
		}
		return returnDamage;		
	}
	else
	{
		// End:0x453
		if(__NFUN_114__(ThisDamage, Class'BaseFX.ElectricalDamage'))
		{
			returnDamage = Damage;
			// End:0x44A
			if(__NFUN_180__(TakesShockerDamage, 0.0000000))
			{
				returnDamage = 0;
			}
			return returnDamage;			
		}
		else
		{
			// End:0x491
			if(__NFUN_132__(__NFUN_258__(ThisDamage, Class'BaseFX.BurnedDamage'), __NFUN_258__(ThisDamage, Class'BaseFX.OnFireDamage')))
			{
				returnDamage = int(__NFUN_171__(float(Damage), TakesOnFireDamage));
				return returnDamage;
			}
		}
	}
	return Damage;
	return;
}
