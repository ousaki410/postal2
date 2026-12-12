Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.DecideScytheChop'
function DecideScytheChop()
{
	local @NULL instigatedBy;

	// End:0x45
	if(__NFUN_132__(__NFUN_132__(__NFUN_129__(P2GameInfo(Level.Game).bEnableDismemberment), bNoDismemberment), __NFUN_129__(Class'Postal2Game.P2Player'.static.BloodMode())))
	{
		return false;
	}
	cutindex = -2;
	// End:0x12A
	if(__NFUN_130__(__NFUN_130__(__NFUN_151__(Health, 0), __NFUN_129__(bIsDeathCrawling)), __NFUN_129__(bIsCrouched)))
	{
		usecoords = GetBoneCoords('MALE01 neck');
		// End:0xD1
		if(__NFUN_177__(HitLocation.Z, __NFUN_175__(usecoords.Origin.Z, 15.0000000)))
		{
			// End:0xCE
			if(__NFUN_130__(__NFUN_129__(bMissingTopHalf), __NFUN_119__(myHead, none)))
			{
				cutindex = -1;
			}			
		}
		else
		{
			// End:0x107
			if(__NFUN_176__(HitLocation.Z, __NFUN_175__(Location.Z, 15.0000000)))
			{
				// End:0x104
				if(__NFUN_129__(bMissingBottomHalf))
				{
					cutindex = 4;
				}				
			}
			else
			{
				// End:0x127
				if(__NFUN_130__(__NFUN_129__(bMissingTopHalf), __NFUN_129__(bMissingBottomHalf)))
				{
					cutindex = 9;
				}
			}
		}		
	}
	else
	{
		usecoords = GetBoneCoords('MALE01 spine1');
		CheckDist = __NFUN_225__(__NFUN_216__(usecoords.Origin, HitLocation));
		// End:0x187
		if(__NFUN_130__(__NFUN_130__(__NFUN_176__(CheckDist, float(60)), __NFUN_129__(bMissingTopHalf)), __NFUN_129__(bMissingBottomHalf)))
		{
			cutindex = 9;			
		}
		else
		{
			usecoords = GetBoneCoords('MALE01 neck');
			CheckDist = __NFUN_225__(__NFUN_216__(usecoords.Origin, HitLocation));
			// End:0x215
			if(__NFUN_130__(__NFUN_129__(bMissingTopHalf), __NFUN_119__(myHead, none)))
			{
				// End:0x1FC
				if(__NFUN_130__(__NFUN_130__(bMissingLegParts, __NFUN_151__(Health, 0)), __NFUN_114__(DamageType, Class'AWEffects.FlyingScytheDamage')))
				{
					__NFUN_182__(CheckDist, 0.5000000);
				}
				// End:0x215
				if(__NFUN_176__(CheckDist, float(60)))
				{
					cutindex = -1;
				}
			}
			// End:0x274
			if(__NFUN_154__(cutindex, -2))
			{
				usecoords = GetBoneCoords(SeverBone[4]);
				CheckDist = __NFUN_225__(__NFUN_216__(usecoords.Origin, HitLocation));
				// End:0x274
				if(__NFUN_130__(__NFUN_176__(CheckDist, float(60)), __NFUN_129__(bMissingBottomHalf)))
				{
					cutindex = 4;
				}
			}
		}
	}
	// End:0x2A4
	if(__NFUN_154__(cutindex, 9))
	{
		ChopInHalf(instigatedBy, DamageType, Momentum, Damage, HitLocation);
		return true;		
	}
	else
	{
		// End:0x327
		if(__NFUN_155__(cutindex, -2))
		{
			breturn1 = HandleSever(instigatedBy, Momentum, DamageType, cutindex, Damage, HitLocation);
			// End:0x312
			if(__NFUN_154__(cutindex, 4))
			{
				breturn2 = HandleSever(instigatedBy, Momentum, DamageType, 6, Damage, HitLocation);
			}
			return __NFUN_132__(breturn1, breturn2);			
		}
		else
		{
			return false;
		}
	}
	return;
}
