Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.CutThisLimb'
function CutThisLimb()
{
	local @NULL instigatedBy;

	bMissingLimbs = true;
	// End:0x2A
	if(__NFUN_132__(__NFUN_154__(cutindex, 4), __NFUN_154__(cutindex, 6)))
	{
		bMissingLegParts = true;
	}
	// End:0x69
	if(__NFUN_130__(__NFUN_119__(PersonController(Controller), none), __NFUN_132__(__NFUN_154__(cutindex, 2), __NFUN_154__(cutindex, 0))))
	{
		PersonController(Controller).ThrowWeapon();
	}
	SetBoneScale(__NFUN_146__(cutindex, 1), 0.0000000, SeverBone[__NFUN_146__(cutindex, 1)]);
	SetBoneScale(cutindex, 0.2000000, SeverBone[cutindex]);
	BoneArr[__NFUN_146__(cutindex, 1)] = 0;
	BoneArr[cutindex] = 0;
	usec = GetBoneCoords(SeverBone[__NFUN_146__(cutindex, 1)]);
	HitLocation = usec.Origin;
	LimbRot = Rotator(usec.XAxis);
	HitLocation = __NFUN_215__(__NFUN_213__(float(25), Vector(LimbRot)), HitLocation);
	Momentum = __NFUN_213__(LimbMomMag, __NFUN_215__(__NFUN_226__(__NFUN_216__(HitLocation, Location)), __NFUN_213__(0.0100000, __NFUN_252__())));
	uselimb = __NFUN_278__(LimbClass, self,, HitLocation, Rotation);
	// End:0x26D
	if(__NFUN_119__(uselimb, none))
	{
		uselimb.SetupLimb(Skins[0], AmbientGlow, LimbRot, bIsFat, bIsFemale, bPants);
		uselimb.GiveMomentum(Momentum);
		// End:0x1CB
		if(__NFUN_119__(AWZombie(self), none))
		{
			uselimb.SetLimbToDissolve(TimeTillDissolve);
		}
		// End:0x1E9
		if(__NFUN_150__(cutindex, 2))
		{
			uselimb.ConvertToLeftArm();			
		}
		else
		{
			// End:0x207
			if(__NFUN_150__(cutindex, 4))
			{
				uselimb.ConvertToRightArm();				
			}
			else
			{
				// End:0x225
				if(__NFUN_150__(cutindex, 6))
				{
					uselimb.ConvertToLeftLeg();					
				}
				else
				{
					uselimb.ConvertToRightLeg();
				}
			}
		}
		usec2 = GetBoneCoords(SeverBone[cutindex]);
		usev = __NFUN_214__(__NFUN_215__(usec.Origin, usec2.Origin), float(2));
	}
	// End:0x288
	if(__NFUN_176__(__NFUN_195__(), DoBlood))
	{
		__NFUN_278__(Class'BasePeople.LimbExplode', self,, usev);
	}
	// End:0x2A6
	if(__NFUN_176__(__NFUN_195__(), DoSound))
	{
		__NFUN_264__(CutLimbSound,,,,, GetRandPitch());
	}
	usestump = __NFUN_278__(StumpClass, self,, usec2.Origin);
	Stumps.Insert(Stumps.Length, 1);
	Stumps[__NFUN_147__(Stumps.Length, 1)] = usestump;
	AttachToBone(usestump, SeverBone[cutindex]);
	usestump.SetupStump(Skins[0], AmbientGlow, bIsFat, bIsFemale, bPants, bSkirt);
	// End:0x349
	if(__NFUN_150__(cutindex, 2))
	{
		usestump.ConvertToLeftArm();		
	}
	else
	{
		// End:0x367
		if(__NFUN_150__(cutindex, 4))
		{
			usestump.ConvertToRightArm();			
		}
		else
		{
			// End:0x385
			if(__NFUN_150__(cutindex, 6))
			{
				usestump.ConvertToLeftLeg();				
			}
			else
			{
				usestump.ConvertToRightLeg();
			}
		}
	}
	sblood = __NFUN_278__(StumpBloodClass, self,, usec2.Origin);
	AttachToBone(sblood, SeverBone[cutindex]);
	// End:0x3E9
	if(__NFUN_119__(AWDude(instigatedBy), none))
	{
		AWDude(instigatedBy).CutLimb(self);
	}
	return;
}
