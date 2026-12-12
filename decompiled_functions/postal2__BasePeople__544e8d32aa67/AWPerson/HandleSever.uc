Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.HandleSever'
function HandleSever()
{
	local @NULL instigatedBy;

	// End:0x50
	if(__NFUN_132__(__NFUN_132__(__NFUN_129__(P2GameInfo(Level.Game).bEnableDismemberment), bNoDismemberment), __NFUN_129__(Class'Postal2Game.P2Player'.static.BloodMode())))
	{
		ConvertToCuttingDamage(DamageType);
		return false;
	}
	// End:0x75
	if(__NFUN_154__(cutindex, -2))
	{
		cutindex = DecideSeverBone(HitLocation, DamageType);
	}
	// End:0x94
	if(__NFUN_154__(cutindex, -2))
	{
		ConvertToCuttingDamage(DamageType);
		return false;		
	}
	else
	{
		// End:0x1AC
		if(__NFUN_155__(cutindex, -1))
		{
			// End:0x19C
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(BoneArr[cutindex]), 1), P2GameInfo(Level.Game).bEnableDismemberment), __NFUN_129__(bNoDismemberment)), Class'Postal2Game.P2Player'.static.BloodMode()), __NFUN_132__(__NFUN_114__(P2Player(Controller), none), __NFUN_152__(Health, 0))))
			{
				// End:0x16D
				if(__NFUN_132__(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.SuperShotgunBodyDamage'), __NFUN_258__(DamageType, Class'BaseFX.BulletDamage')), __NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage')))
				{
					CutThisLimb(instigatedBy, cutindex, Momentum, 0.0000000, 1.0000000);					
				}
				else
				{
					CutThisLimb(instigatedBy, cutindex, Momentum, 1.0000000, 1.0000000);
				}
				CheckIfStumped(instigatedBy);
				return true;				
			}
			else
			{
				ConvertToCuttingDamage(DamageType);
				return false;
			}			
		}
		else
		{
			// End:0x2C9
			if(__NFUN_130__(bHeadCanComeOff, __NFUN_119__(myHead, none)))
			{
				Momentum = __NFUN_213__(HeadMomMag, __NFUN_215__(vect(0.0000000, 0.0000000, 1.0000000), __NFUN_213__(0.0500000, __NFUN_252__())));
				PopOffHead(HitLocation, Momentum);
				__NFUN_264__(BladeCleaveNeckSound,,,,, GetRandPitch());
				Damage = Health;
				// End:0x239
				if(__NFUN_119__(AWDude(instigatedBy), none))
				{
					AWDude(instigatedBy).CutOffHead(self);
				}
				// End:0x2C4
				if(__NFUN_130__(__NFUN_119__(AWZombie(self), none), __NFUN_119__(PlayerController(instigatedBy.Controller), none)))
				{
					// End:0x2C4
					if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
					{
						PlayerController(instigatedBy.Controller).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(instigatedBy.Controller), 'ZombiesBeheaded', 1, true);
					}
				}
				return true;				
			}
			else
			{
				ConvertToCuttingDamage(DamageType);
				return true;
			}
		}
	}
	return false;
	return;
}
