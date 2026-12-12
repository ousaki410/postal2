Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	StartDamage = float(Damage);
	// End:0x39
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'), __NFUN_114__(DamageType, Class'BaseFX.OnFireDamage')))
	{
		__NFUN_160__(Damage, float(2));
	}
	// End:0x5F
	if(__NFUN_258__(DamageType, Class'BaseFX.SledgeDamage'))
	{
		Damage = int(__NFUN_171__(TakesSledgeDamage, float(Damage)));
	}
	// End:0x85
	if(__NFUN_258__(DamageType, MyDamage))
	{
		Damage = int(__NFUN_171__(TakesCowDamage, float(Damage)));
	}
	Rot = Vector(Rotation);
	diff = __NFUN_216__(HitLocation, Location);
	dmom.Z = 0.0000000;
	dmom = __NFUN_226__(diff);
	dot1 = __NFUN_219__(Rot, dmom);
	usec = GetBoneCoords('Bip01 Head');
	// End:0x156
	if(__NFUN_258__(DamageType, Class'AWEffects.HeadKillDamage'))
	{
		Health = 0;
		// End:0x11B
		if(__NFUN_119__(instigatedBy, none))
		{
			Killer = instigatedBy.GetKillerController();
		}
		// End:0x136
		if(bPhysicsAnimUpdate)
		{
			TearOffMomentum = __NFUN_214__(Momentum, Mass);
		}
		Died(Killer, DamageType, HitLocation);
		bNoSuper = true;		
	}
	else
	{
		// End:0x313
		if(__NFUN_177__(dot1, -0.2000000))
		{
			// End:0x217
			if(__NFUN_132__(__NFUN_258__(DamageType, HeadExplodeDamageClass), __NFUN_130__(__NFUN_258__(DamageType, HeadExplodeDamageClass2), __NFUN_176__(__NFUN_225__(__NFUN_216__(instigatedBy.Location, Location)), HeadExplodeMaxDist2))))
			{
				Health = 0;
				ExplodedHead(instigatedBy);
				// End:0x1DC
				if(__NFUN_119__(instigatedBy, none))
				{
					Killer = instigatedBy.GetKillerController();
				}
				// End:0x1F7
				if(bPhysicsAnimUpdate)
				{
					TearOffMomentum = __NFUN_214__(Momentum, Mass);
				}
				Died(Killer, DamageType, HitLocation);
				bNoSuper = true;				
			}
			else
			{
				// End:0x23C
				if(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage'))
				{
					HeadDamage = __NFUN_171__(HeadTakesScytheDamage, StartDamage);					
				}
				else
				{
					// End:0x25E
					if(__NFUN_258__(DamageType, Class'BaseFX.MacheteDamage'))
					{
						HeadDamage = __NFUN_171__(HeadTakesMacheteDamage, StartDamage);
					}
				}
				__NFUN_185__(HeadHealth, HeadDamage);
				// End:0x313
				if(__NFUN_178__(HeadHealth, float(0)))
				{
					Health = 0;
					SeverHead();
					// End:0x2E2
					if(__NFUN_129__(bZombie))
					{
						// End:0x2AF
						if(__NFUN_119__(instigatedBy, none))
						{
							Killer = instigatedBy.GetKillerController();
						}
						// End:0x2CA
						if(bPhysicsAnimUpdate)
						{
							TearOffMomentum = __NFUN_214__(Momentum, Mass);
						}
						Died(Killer, DamageType, HitLocation);						
					}
					else
					{
						// End:0x30B
						if(__NFUN_119__(MadCowController(Controller), none))
						{
							MadCowController(Controller).HeadSevered(instigatedBy);
						}
					}
					bNoSuper = true;
				}
			}
		}
	}
	// End:0x3E8
	if(__NFUN_129__(bNoSuper))
	{
		Rot = Vector(Rotation);
		dmom = Momentum;
		dmom.Z = 0.0000000;
		dmom = __NFUN_226__(dmom);
		dot1 = __NFUN_219__(Rot, dmom);
		// End:0x3B8
		if(__NFUN_177__(__NFUN_186__(dot1), 0.9000000))
		{
			diff = __NFUN_226__(__NFUN_216__(Location, HitLocation));
			dot2 = __NFUN_219__(Rot, diff);
			// End:0x3B5
			if(__NFUN_177__(__NFUN_186__(dot2), 0.8000000))
			{
				bBodyHit = true;
			}			
		}
		else
		{
			bBodyHit = true;
		}
		// End:0x3E8
		if(bBodyHit)
		{
			TakeDamageSuper(Damage, instigatedBy, HitLocation, Momentum, DamageType);
		}
	}
	return;
}
