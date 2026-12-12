Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.HandleSledge'
function HandleSledge()
{
	local @NULL instigatedBy;

	usedir = __NFUN_226__(Momentum);
	usedir.Z = 0.0000000;
	damagedot = __NFUN_219__(Vector(Rotation), usedir);
	// End:0x12F
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(instigatedBy, none), __NFUN_119__(P2Player(instigatedBy.Controller), none)), P2Player(instigatedBy.Controller).bLimbSnapper), __NFUN_151__(Health, 0)), __NFUN_119__(myHead, none)), __NFUN_177__(__NFUN_186__(damagedot), 0.9700000)), __NFUN_114__(DamageType, Class'BaseFX.FlyingSledgeDamage')), __NFUN_129__(bMissingLimbs)))
	{
		BlowOffHeadAndLimbs(instigatedBy, Momentum, Damage);
		Momentum.X = __NFUN_171__(Momentum.X, float(2));
		Momentum.Y = __NFUN_171__(Momentum.Y, float(2));
		Momentum.Z = __NFUN_172__(Momentum.Z, float(2));
		return true;		
	}
	else
	{
		// End:0x27F
		if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_130__(bMissingLegParts, __NFUN_151__(Health, 0)), __NFUN_114__(DamageType, Class'BaseFX.FlyingSledgeDamage')), __NFUN_177__(HitLocation.Z, Location.Z)), __NFUN_114__(DamageType, Class'AWEffects.SwipeSmashDamage')), bHeadCanComeOff), __NFUN_119__(myHead, none)))
		{
			// End:0x26F
			if(Class'Postal2Game.P2Player'.static.BloodMode())
			{
				ExplodeHead(HitLocation, Momentum);
				// End:0x1E1
				if(__NFUN_119__(AWDude(instigatedBy), none))
				{
					AWDude(instigatedBy).CrushedHead(self);
				}
				// End:0x26F
				if(__NFUN_130__(__NFUN_119__(PlayerController(instigatedBy.Controller), none), __NFUN_119__(DamageType, Class'BaseFX.BaseballBatDamage')))
				{
					// End:0x26F
					if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
					{
						PlayerController(instigatedBy.Controller).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(instigatedBy.Controller), 'SledgeFaceshots', 1, true);
					}
				}
			}
			Damage = Health;
			return true;			
		}
		else
		{
			return false;
		}
	}
	return;
}
