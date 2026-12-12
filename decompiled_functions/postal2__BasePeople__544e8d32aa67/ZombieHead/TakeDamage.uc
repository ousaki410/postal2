Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.ZombieHead.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x11
	if(__NFUN_114__(instigatedBy, Owner))
	{
		return;
	}
	LastHurter = instigatedBy;
	// End:0x44
	if(__NFUN_130__(__NFUN_114__(MyBody, none), __NFUN_258__(ThisDamage, Class'BaseFX.BulletDamage')))
	{
		bDoExplode = true;		
	}
	else
	{
		// End:0x7A
		if(__NFUN_132__(__NFUN_114__(ThisDamage, Class'BaseFX.ShotGunDamage'), __NFUN_114__(ThisDamage, Class'BaseFX.SuperShotgunDamage')))
		{
			CheckDist = 300.0000000;
			bCheckExplode = true;			
		}
		else
		{
			// End:0x95
			if(__NFUN_258__(ThisDamage, Class'BaseFX.RifleDamage'))
			{
				bDoExplode = true;				
			}
			else
			{
				// End:0xB0
				if(__NFUN_258__(ThisDamage, Class'BaseFX.SledgeDamage'))
				{
					bDoExplode = true;					
				}
				else
				{
					// End:0xCB
					if(__NFUN_258__(ThisDamage, Class'AWEffects.SwipeSmashDamage'))
					{
						bDoExplode = true;						
					}
					else
					{
						// End:0xE6
						if(__NFUN_258__(ThisDamage, Class'BaseFX.ExplodedDamage'))
						{
							bDoExplode = true;							
						}
						else
						{
							// End:0x113
							if(__NFUN_132__(__NFUN_258__(ThisDamage, Class'BaseFX.ChainSawDamage'), __NFUN_258__(ThisDamage, Class'BaseFX.ChainSawBodyDamage')))
							{
								bDoExplode = true;								
							}
							else
							{
								// End:0x16D
								if(__NFUN_130__(__NFUN_130__(__NFUN_114__(MyBody, none), __NFUN_132__(__NFUN_258__(ThisDamage, Class'BaseFX.ScytheDamage'), __NFUN_258__(ThisDamage, Class'BaseFX.MacheteDamage'))), __NFUN_177__(__NFUN_175__(Level.TimeSeconds, float(TimeAtCut)), 2.0000000)))
								{
									bDoExplode = true;
								}
							}
						}
					}
				}
			}
		}
	}
	// End:0x22A
	if(__NFUN_132__(bCheckExplode, bDoExplode))
	{
		Dir = __NFUN_216__(HitLocation, instigatedBy.Location);
		DistToMe = __NFUN_225__(Dir);
		// End:0x22A
		if(__NFUN_132__(__NFUN_176__(DistToMe, CheckDist), bDoExplode))
		{
			// End:0x1EA
			if(__NFUN_119__(MyBody, none))
			{
				MyBody.ExplodeHead(HitLocation, Momentum);				
			}
			else
			{
				// End:0x218
				if(__NFUN_119__(AWDude(instigatedBy), none))
				{
					AWDude(instigatedBy).CrushedHead(FPSPawn(Owner));
				}
				PinataStyleExplodeEffects(HitLocation, Momentum);
			}
			return;
		}
	}
	super(Head).TakeDamage(Dam, instigatedBy, HitLocation, Momentum, ThisDamage);
	return;
}
