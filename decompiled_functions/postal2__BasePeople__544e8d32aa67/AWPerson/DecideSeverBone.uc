Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.DecideSeverBone'
function DecideSeverBone()
{
	local @NULL HitLocation;

	// End:0x16E
	if(__NFUN_130__(__NFUN_130__(__NFUN_151__(Health, 0), __NFUN_129__(bIsDeathCrawling)), __NFUN_129__(bIsCrouched)))
	{
		diff = __NFUN_216__(HitLocation, Location);
		zdiff = diff.Z;
		diff.Z = 0.0000000;
		armdot = __NFUN_219__(Vector(Rotation), __NFUN_226__(diff));
		armcross = __NFUN_220__(Vector(Rotation), __NFUN_226__(diff));
		usecoords = GetBoneCoords('MALE01 neck');
		// End:0xD6
		if(__NFUN_177__(HitLocation.Z, __NFUN_175__(usecoords.Origin.Z, 10.0000000)))
		{
			// End:0xCD
			if(__NFUN_129__(bMissingTopHalf))
			{
				return -1;				
			}
			else
			{
				return -2;
			}			
		}
		else
		{
			// End:0x118
			if(__NFUN_177__(zdiff, __NFUN_169__(25.0000000)))
			{
				// End:0x10F
				if(__NFUN_129__(bMissingTopHalf))
				{
					// End:0x109
					if(__NFUN_176__(armcross.Z, float(0)))
					{
						return 0;						
					}
					else
					{
						return 2;
					}					
				}
				else
				{
					return -2;
				}				
			}
			else
			{
				// End:0x165
				if(__NFUN_129__(bMissingBottomHalf))
				{
					// End:0x15F
					if(__NFUN_132__(__NFUN_130__(__NFUN_176__(armcross.Z, float(0)), __NFUN_154__(int(BoneArr[4]), 1)), __NFUN_154__(int(BoneArr[6]), 0)))
					{
						return 4;						
					}
					else
					{
						return 6;
					}					
				}
				else
				{
					return -2;
				}
			}
		}		
	}
	else
	{
		// End:0x1EA
		if(__NFUN_119__(myHead, none))
		{
			usecoords = GetBoneCoords('MALE01 neck');
			CheckDist = __NFUN_225__(__NFUN_216__(usecoords.Origin, HitLocation));
			fardist = CheckDist;
			// End:0x1E7
			if(__NFUN_130__(__NFUN_130__(__NFUN_151__(Health, 0), bMissingLegParts), __NFUN_114__(dtype, Class'AWEffects.FlyingMacheteDamage')))
			{
				fardist = __NFUN_171__(0.5000000, fardist);
			}			
		}
		else
		{
			fardist = 65535.0000000;
		}
		pickI = -1;
		i = 0;
		J0x207:

		// End:0x299 [Loop If]
		if(__NFUN_150__(i, SeverBone.Length))
		{
			// End:0x28D
			if(__NFUN_132__(__NFUN_154__(int(BoneArr[i]), 1), __NFUN_176__(__NFUN_195__(), 0.2000000)))
			{
				usecoords = GetBoneCoords(SeverBone[i]);
				CheckDist = __NFUN_225__(__NFUN_216__(usecoords.Origin, HitLocation));
				// End:0x28D
				if(__NFUN_176__(CheckDist, fardist))
				{
					fardist = CheckDist;
					pickI = i;
				}
			}
			__NFUN_161__(i, 2);
			// [Loop Continue]
			goto J0x207;
		}
		// End:0x2B9
		if(__NFUN_130__(bMissingTopHalf, __NFUN_150__(pickI, 4)))
		{
			return -2;			
		}
		else
		{
			// End:0x2E4
			if(__NFUN_130__(__NFUN_130__(bMissingBottomHalf, __NFUN_153__(pickI, 4)), __NFUN_150__(pickI, 9)))
			{
				return -2;
			}
		}
		return pickI;
	}
	return 0;
	return;
}
