Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	SayTime = 0.0000000;
	randcheck = __NFUN_195__();
	// End:0x51
	if(__NFUN_114__(DamageType, Class'BaseFX.CrackSmokingDamage'))
	{
		SayTime = MyPawn.Say(MyPawn.myDialog.lDude_GotHurtByCrack);		
	}
	else
	{
		// End:0x1B6
		if(__NFUN_129__(bStillYelling))
		{
			// End:0xCD
			if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'), __NFUN_114__(DamageType, Class'BaseFX.OnFireDamage')))
			{
				// End:0xC2
				if(__NFUN_177__(MyPawn.TakesOnFireDamage, float(0)))
				{
					SayTime = MyPawn.Say(MyPawn.myDialog.lGrunt);					
				}
				else
				{
					bExitNow = true;
				}				
			}
			else
			{
				// End:0x10E
				if(MyPawn.bCrotchHit)
				{
					SayTime = MyPawn.Say(MyPawn.myDialog.lGotHitInCrotch);					
				}
				else
				{
					// End:0x14C
					if(__NFUN_176__(randcheck, 0.8500000))
					{
						SayTime = MyPawn.Say(MyPawn.myDialog.lGrunt);						
					}
					else
					{
						// End:0x18A
						if(__NFUN_176__(randcheck, 0.9000000))
						{
							SayTime = MyPawn.Say(MyPawn.myDialog.lGotHit);							
						}
						else
						{
							SayTime = MyPawn.Say(MyPawn.myDialog.lCussing);
						}
					}
				}
			}
		}
	}
	// End:0x1D4
	if(__NFUN_177__(SayTime, float(0)))
	{
		bStillYelling = true;
		__NFUN_280__(SayTime, false);
	}
	// End:0x355
	if(__NFUN_129__(bExitNow))
	{
		ClientHurtBars(instigatedBy);
		// End:0x32D
		if(__NFUN_130__(__NFUN_119__(instigatedBy, none), __NFUN_132__(__NFUN_130__(__NFUN_129__(FPSPawn(instigatedBy).bPlayer), __NFUN_258__(DamageType, Class'BaseFX.BulletDamage')), __NFUN_258__(DamageType, Class'BaseFX.OnFireDamage'))))
		{
			DamageThisHitTime = Level.TimeSeconds;
			// End:0x2B6
			if(__NFUN_181__(DamageFirstHitTime, float(0)))
			{
				// End:0x2B6
				if(__NFUN_130__(__NFUN_130__(__NFUN_177__(__NFUN_175__(DamageThisHitTime, DamageFirstHitTime), 10.0000000), __NFUN_177__(__NFUN_174__(float(Damage), DamageTotal), float(0))), __NFUN_176__(__NFUN_172__(__NFUN_174__(float(Damage), DamageTotal), __NFUN_175__(DamageThisHitTime, DamageFirstHitTime)), 5.0000000)))
				{
					DamageTotal = 0.0000000;
				}
			}
			// End:0x2F2
			if(__NFUN_180__(DamageTotal, float(0)))
			{
				DamageTotal = float(Damage);
				DamageFirstHitTime = Level.TimeSeconds;
				DamageRate = 0.0000000;				
			}
			else
			{
				__NFUN_184__(DamageTotal, float(Damage));
				// End:0x32D
				if(__NFUN_177__(__NFUN_175__(DamageThisHitTime, DamageFirstHitTime), float(0)))
				{
					DamageRate = __NFUN_172__(DamageTotal, __NFUN_175__(DamageThisHitTime, DamageFirstHitTime));
				}
			}
		}
		// End:0x343
		if(__NFUN_258__(DamageType, Class'BaseFX.ChemDamage'))
		{
			FlashChemHurt();
		}
		damageAttitudeTo(instigatedBy, float(Damage));
	}
	return;
}
