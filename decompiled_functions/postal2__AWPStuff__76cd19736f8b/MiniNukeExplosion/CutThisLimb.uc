Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.MiniNukeExplosion.CutThisLimb'
function CutThisLimb()
{
	local @NULL BlowOffPawn;

	BlowOffPawn.bMissingLimbs = true;
	// End:0x4E
	if(__NFUN_132__(__NFUN_154__(cutindex, BlowOffPawn.4), __NFUN_154__(cutindex, BlowOffPawn.6)))
	{
		BlowOffPawn.bMissingLegParts = true;
	}
	BlowOffPawn.SetBoneScale(__NFUN_146__(cutindex, 1), 0.0000000, BlowOffPawn.SeverBone[__NFUN_146__(cutindex, 1)]);
	BlowOffPawn.SetBoneScale(cutindex, 0.2000000, BlowOffPawn.SeverBone[cutindex]);
	BlowOffPawn.BoneArr[__NFUN_146__(cutindex, 1)] = 0;
	BlowOffPawn.BoneArr[cutindex] = 0;
	usec = BlowOffPawn.GetBoneCoords(BlowOffPawn.SeverBone[__NFUN_146__(cutindex, 1)]);
	HitLocation = usec.Origin;
	LimbRot = Rotator(usec.XAxis);
	HitLocation = __NFUN_215__(__NFUN_213__(float(BlowOffPawn.25), Vector(LimbRot)), HitLocation);
	UseMom = __NFUN_215__(Momentum, __NFUN_213__(float(300), __NFUN_252__()));
	uselimb = __NFUN_278__(BlowOffPawn.LimbClass, BlowOffPawn,, HitLocation, Rotation);
	// End:0x2F5
	if(__NFUN_119__(uselimb, none))
	{
		uselimb.SetupLimb(BlowOffPawn.Skins[0], BlowOffPawn.AmbientGlow, LimbRot, BlowOffPawn.bIsFat, BlowOffPawn.bIsFemale, BlowOffPawn.bPants);
		uselimb.GiveMomentum(Momentum);
		// End:0x234
		if(__NFUN_150__(cutindex, BlowOffPawn.2))
		{
			uselimb.ConvertToLeftArm();			
		}
		else
		{
			// End:0x25B
			if(__NFUN_150__(cutindex, BlowOffPawn.4))
			{
				uselimb.ConvertToRightArm();				
			}
			else
			{
				// End:0x282
				if(__NFUN_150__(cutindex, BlowOffPawn.6))
				{
					uselimb.ConvertToLeftLeg();					
				}
				else
				{
					uselimb.ConvertToRightLeg();
				}
			}
		}
		usec2 = BlowOffPawn.GetBoneCoords(BlowOffPawn.SeverBone[cutindex]);
		usev = __NFUN_214__(__NFUN_215__(usec.Origin, usec2.Origin), float(2));
		uselimb.CatchOnFire(FPSPawn(Instigator));
	}
	// End:0x314
	if(__NFUN_176__(__NFUN_195__(), DoBlood))
	{
		__NFUN_278__(Class'BasePeople.LimbExplode', BlowOffPawn,, usev);
	}
	// End:0x344
	if(__NFUN_176__(__NFUN_195__(), DoSound))
	{
		BlowOffPawn.__NFUN_264__(BlowOffPawn.CutLimbSound,,,,, GetRandPitch());
	}
	usestump = __NFUN_278__(BlowOffPawn.StumpClass, BlowOffPawn,, usec2.Origin);
	BlowOffPawn.Stumps.Insert(BlowOffPawn.Stumps.Length, 1);
	BlowOffPawn.Stumps[__NFUN_147__(BlowOffPawn.Stumps.Length, 1)] = usestump;
	BlowOffPawn.AttachToBone(usestump, BlowOffPawn.SeverBone[cutindex]);
	usestump.SetupStump(BlowOffPawn.Skins[0], BlowOffPawn.AmbientGlow, BlowOffPawn.bIsFat, BlowOffPawn.bIsFemale, BlowOffPawn.bPants, BlowOffPawn.bSkirt);
	// End:0x469
	if(__NFUN_150__(cutindex, BlowOffPawn.2))
	{
		usestump.ConvertToLeftArm();		
	}
	else
	{
		// End:0x490
		if(__NFUN_150__(cutindex, BlowOffPawn.4))
		{
			usestump.ConvertToRightArm();			
		}
		else
		{
			// End:0x4B7
			if(__NFUN_150__(cutindex, BlowOffPawn.6))
			{
				usestump.ConvertToLeftLeg();				
			}
			else
			{
				usestump.ConvertToRightLeg();
			}
		}
	}
	// End:0x4EF
	if(__NFUN_119__(AWDude(instigatedBy), none))
	{
		AWDude(instigatedBy).CutLimb(BlowOffPawn);
	}
	return;
}
