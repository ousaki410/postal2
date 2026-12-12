Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.ClientSetupStump'
simulated function ClientSetupStump()
{
	local @NULL aStump;

	// End:0x21
	if(__NFUN_132__(__NFUN_114__(aStump, none), aStump.bDeleteMe))
	{
		return;
	}
	aStump.SetupStump(Skins[0], AmbientGlow, bIsFat, bIsFemale, bPants, bSkirt);
	aStump.bTearOff = true;
	// End:0xE1
	if(__NFUN_254__(aStump.AttachmentBone, 'MALE01 spine2'))
	{
		// End:0xCD
		if(__NFUN_176__(__NFUN_175__(Level.TimeSeconds, LastRenderTime), 1.0000000))
		{
			SetBoneScale(9, __NFUN_172__(1.0000000, 1000.0000000), 'MALE01 pelvis');
			SetBoneScale(__NFUN_146__(9, 1), 1000.0000000, 'MALE01 spine1');			
		}
		else
		{
			aStump.bHidden = true;
		}		
	}
	else
	{
		// End:0x1EA
		if(__NFUN_254__(aStump.AttachmentBone, 'MALE01 spine'))
		{
			SetBoneDirection(SeverBone[0], rot(0, 0, 0), vect(0.0000000, 0.0000000, 0.0000000), 0.0000000);
			SetBoneDirection(SeverBone[1], rot(0, 0, 0), vect(0.0000000, 0.0000000, 0.0000000), 0.0000000);
			SetBoneDirection(SeverBone[2], rot(0, 0, 0), vect(0.0000000, 0.0000000, 0.0000000), 0.0000000);
			SetBoneDirection(SeverBone[3], rot(0, 0, 0), vect(0.0000000, 0.0000000, 0.0000000), 0.0000000);
			SetBoneDirection('MALE01 spine1', rot(0, 0, 0), vect(0.0000000, 0.0000000, 0.0000000), 0.0000000);
			SetBoneScale(9, 0.0000000, 'MALE01 spine1');			
		}
		else
		{
			i = 0;
			J0x1F1:

			// End:0x22E [Loop If]
			if(__NFUN_150__(i, SeverBone.Length))
			{
				// End:0x222
				if(__NFUN_254__(aStump.AttachmentBone, SeverBone[i]))
				{
					// [Explicit Break]
					goto J0x22E;
				}
				__NFUN_161__(i, 2);
				// [Loop Continue]
				goto J0x1F1;
			}
			J0x22E:

			SetBoneDirection(SeverBone[__NFUN_146__(i, 1)], rot(0, 0, 0), vect(0.0000000, 0.0000000, 0.0000000), 0.0000000);
			SetBoneScale(__NFUN_146__(i, 1), 0.0000000, SeverBone[__NFUN_146__(i, 1)]);
			SetBoneDirection(SeverBone[i], rot(0, 0, 0), vect(0.0000000, 0.0000000, 0.0000000), 0.0000000);
			SetBoneScale(i, 0.2000000, SeverBone[i]);
		}
	}
	Stumps.Insert(Stumps.Length, 1);
	Stumps[__NFUN_147__(Stumps.Length, 1)] = aStump;
	return;
}
