Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ChamelHead.Find'
function Find()
{
	local @NULL P;

	// End:0x22
	if(bValidate)
	{
		__NFUN_231__(__NFUN_168__(string(self), "Validation start"));
	}
	// End:0x3A
	if(__NFUN_154__(int(ReqBody), int(3)))
	{
		ReqBody = 1;
	}
	// End:0x2EA
	if(__NFUN_151__(P.ChamelHeadSkins.Length, 0))
	{
		J0x4F:

		bTryAgain = false;
		LowestSkin = -1;
		LowestRefCount = 10000;
		Skin = 0;
		J0x74:

		// End:0x21A [Loop If]
		if(__NFUN_130__(__NFUN_150__(Skin, P.ChamelHeadSkins.Length), __NFUN_255__(P.ChamelHeadSkins[Skin], 'End')))
		{
			// End:0x210
			if(__NFUN_255__(P.ChamelHeadSkins[Skin], 'None'))
			{
				// End:0x1C4
				if(ParseSkin(string(P.ChamelHeadSkins[Skin]), UniqueID, Gender, Race, Body, MeshName))
				{
					// End:0x13D
					if(bValidate)
					{
						GetSkin(P, string(P.ChamelHeadSkins[Skin]));
						GetMesh(P, MeshName);
					}
					// End:0x1C1
					if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(ReqGender), int(Gender)), __NFUN_154__(int(ReqRace), int(Race))), __NFUN_154__(int(ReqBody), int(Body))))
					{
						// End:0x1C1
						if(__NFUN_150__(SkinRefCounts[UniqueID], LowestRefCount))
						{
							LowestRefCount = SkinRefCounts[UniqueID];
							LowestSkin = Skin;
							LowestUniqueID = UniqueID;
							LowestMeshName = MeshName;
						}
					}
					// [Explicit Continue]
					goto J0x210;
				}
				__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Couldn't parse info from skin ", string(P.ChamelHeadSkins[Skin])), " for "), string(P)));
			}
			J0x210:

			__NFUN_165__(Skin);
			// [Loop Continue]
			goto J0x74;
		}
		// End:0x2DB
		if(__NFUN_153__(LowestSkin, 0))
		{
			FoundSkin = GetSkin(P, string(P.ChamelHeadSkins[LowestSkin]));
			FoundMesh = GetMesh(P, LowestMeshName);
			FoundID = LowestUniqueID;
			// End:0x290
			if(__NFUN_130__(__NFUN_119__(FoundSkin, none), __NFUN_119__(FoundMesh, none)))
			{
				bSuccess = true;				
			}
			else
			{
				__NFUN_232__("Couldn't use skin, checking for another one...");
				SkinRefCounts[LowestUniqueID] = 10000;
				bTryAgain = true;
			}
		}
		// End:0x4F
		if(!(__NFUN_242__(bTryAgain, false)))
			goto J0x4F;		
	}
	else
	{
		__NFUN_232__(__NFUN_112__("No ChamelHeadSkins defined for ", string(P)));
	}
	// End:0x391
	if(__NFUN_129__(bSuccess))
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("No matching or valid skins found (requested ", string(ReqGender)), string(ReqRace)), string(ReqBody)), ") for "), string(P)));
		FoundSkin = none;
		FoundMesh = DefaultMesh;
	}
	// End:0x3B1
	if(bValidate)
	{
		__NFUN_231__(__NFUN_168__(string(self), "Validation end"));
	}
	return bSuccess;
	return;
}
