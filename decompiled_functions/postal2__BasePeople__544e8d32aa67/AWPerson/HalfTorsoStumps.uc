Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.HalfTorsoStumps'
function HalfTorsoStumps()
{
	local @NULL usecoords;

	usecoords = GetBoneCoords('MALE01 spine2');
	usestump = __NFUN_278__(StumpClass, self,, usecoords.Origin);
	Stumps.Insert(Stumps.Length, 1);
	Stumps[__NFUN_147__(Stumps.Length, 1)] = usestump;
	AttachToBone(usestump, 'MALE01 spine2');
	usestump.SetupStump(Skins[0], AmbientGlow, bIsFat, bIsFemale, bPants, bSkirt);
	usestump.ConvertToTorso();
	usestump.SetRelativeLocation(__NFUN_211__(StumpAdjust));
	usecoords = GetBoneCoords('MALE01 spine1');
	usestump = __NFUN_278__(GutsClass, self,, usecoords.Origin);
	usestump.SetupStump(none, AmbientGlow, bIsFat, bIsFemale, bPants, bSkirt);
	Stumps.Insert(Stumps.Length, 1);
	Stumps[__NFUN_147__(Stumps.Length, 1)] = usestump;
	AttachToBone(usestump, 'MALE01 spine1');
	gutsemitter = __NFUN_278__(GutsEmitterClass1, self,, usecoords.Origin);
	AttachToBone(gutsemitter, 'MALE01 spine1');
	gutsemitter = __NFUN_278__(GutsEmitterClass2, self,, usecoords.Origin);
	AttachToBone(gutsemitter, 'MALE01 spine1');
	return;
}
