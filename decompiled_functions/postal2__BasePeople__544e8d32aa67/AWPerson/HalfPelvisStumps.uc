Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.HalfPelvisStumps'
function HalfPelvisStumps()
{
	local @NULL bottomh;

	TransferStump(4, int(Class'BasePeople.Stump'.default.LeftLegI), bottomh);
	TransferStump(6, int(Class'BasePeople.Stump'.default.RightLegI), bottomh);
	usecoords = GetBoneCoords('MALE01 spine');
	usestump = __NFUN_278__(StumpClass, self,, usecoords.Origin);
	bottomh.Stumps.Insert(bottomh.Stumps.Length, 1);
	bottomh.Stumps[__NFUN_147__(bottomh.Stumps.Length, 1)] = usestump;
	bottomh.AttachToBone(usestump, 'MALE01 spine');
	usestump.SetupStump(Skins[0], AmbientGlow, bIsFat, bIsFemale, bPants, bSkirt);
	usestump.SetRelativeLocation(StumpAdjust);
	usestump.ConvertToPelvis();
	sblood = __NFUN_278__(StumpBloodClass, self,, usecoords.Origin);
	bottomh.AttachToBone(sblood, 'MALE01 spine');
	return;
}
