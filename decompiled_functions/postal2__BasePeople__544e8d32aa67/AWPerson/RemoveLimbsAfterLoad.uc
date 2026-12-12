Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.RemoveLimbsAfterLoad'
static function RemoveLimbsAfterLoad()
{
	local @NULL usepawn;

	// End:0x56C
	if(__NFUN_119__(usepawn, none))
	{
		RemoveOldStump(int(Class'BasePeople.Stump'.default.PelvisI), usepawn, bDestroyOldTorsoStumps);
		RemoveOldStump(int(Class'BasePeople.Stump'.default.TorsoI), usepawn, bDestroyOldTorsoStumps);
		RemoveGuts(usepawn, bDestroyOldTorsoStumps);
		// End:0x1C9
		if(usepawn.bMissingTopHalf)
		{
			usepawn.SetBoneScale(9, 0.0000000, 'MALE01 spine1');
			usecoords = usepawn.GetBoneCoords('MALE01 spine');
			usestump = usepawn.__NFUN_278__(usepawn.StumpClass, usepawn,, usecoords.Origin);
			usepawn.Stumps.Insert(usepawn.Stumps.Length, 1);
			usepawn.Stumps[__NFUN_147__(usepawn.Stumps.Length, 1)] = usestump;
			usepawn.AttachToBone(usestump, 'MALE01 spine');
			usestump.SetupStump(usepawn.Skins[0], usepawn.AmbientGlow, usepawn.bIsFat, usepawn.bIsFemale, usepawn.bPants, usepawn.bSkirt);
			usestump.ConvertToPelvis();
			usestump.SetRelativeLocation(usepawn.default.StumpAdjust);
		}
		// End:0x472
		if(usepawn.bMissingBottomHalf)
		{
			usepawn.SetBoneScale(9, __NFUN_172__(1.0000000, 1000.0000000), 'MALE01 pelvis');
			usepawn.SetBoneScale(__NFUN_146__(9, 1), 1000.0000000, 'MALE01 spine1');
			usecoords = usepawn.GetBoneCoords('MALE01 spine2');
			usestump = usepawn.__NFUN_278__(usepawn.StumpClass, usepawn,, usecoords.Origin);
			usepawn.Stumps.Insert(usepawn.Stumps.Length, 1);
			usepawn.Stumps[__NFUN_147__(usepawn.Stumps.Length, 1)] = usestump;
			usepawn.AttachToBone(usestump, 'MALE01 spine2');
			usestump.SetupStump(usepawn.Skins[0], usepawn.AmbientGlow, usepawn.bIsFat, usepawn.bIsFemale, usepawn.bPants, usepawn.bSkirt);
			usestump.ConvertToTorso();
			usestump.SetRelativeLocation(__NFUN_211__(usepawn.default.StumpAdjust));
			usecoords = usepawn.GetBoneCoords('MALE01 spine1');
			usestump = usepawn.__NFUN_278__(usepawn.GutsClass, usepawn,, usecoords.Origin);
			usestump.SetupStump(none, usepawn.AmbientGlow, usepawn.bIsFat, usepawn.bIsFemale, usepawn.bPants, usepawn.bSkirt);
			TorsoGuts(usestump).SetToFullSize();
			usepawn.Stumps.Insert(usepawn.Stumps.Length, 1);
			usepawn.Stumps[__NFUN_147__(usepawn.Stumps.Length, 1)] = usestump;
			usepawn.AttachToBone(usestump, 'MALE01 spine1');
		}
		// End:0x4AF
		if(__NFUN_154__(int(usepawn.BoneArr[0]), 0))
		{
			usepawn.TransferStump(0, int(Class'BasePeople.Stump'.default.LeftArmI), usepawn);
		}
		// End:0x4EE
		if(__NFUN_154__(int(usepawn.BoneArr[2]), 0))
		{
			usepawn.TransferStump(2, int(Class'BasePeople.Stump'.default.RightArmI), usepawn);
		}
		// End:0x52D
		if(__NFUN_154__(int(usepawn.BoneArr[4]), 0))
		{
			usepawn.TransferStump(4, int(Class'BasePeople.Stump'.default.LeftLegI), usepawn);
		}
		// End:0x56C
		if(__NFUN_154__(int(usepawn.BoneArr[6]), 0))
		{
			usepawn.TransferStump(6, int(Class'BasePeople.Stump'.default.RightLegI), usepawn);
		}
	}
	return;
}
