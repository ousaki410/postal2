Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.Chameleon.TryPick'
function TryPick()
{
	local @NULL P;

	// End:0x22
	if(bDoValidation)
	{
		__NFUN_231__(__NFUN_168__(string(self), "Validation start"));
	}
	// End:0x434
	if(__NFUN_151__(P.ChameleonSkins.Length, 0))
	{
		J0x37:

		bTryAgain = false;
		LowestSkin = -1;
		LowestRefCount = 10000;
		Skin = 0;
		J0x5C:

		// End:0x340 [Loop If]
		if(__NFUN_130__(__NFUN_150__(Skin, P.ChameleonSkins.Length), __NFUN_255__(P.ChameleonSkins[Skin], 'End')))
		{
			// End:0x336
			if(__NFUN_255__(P.ChameleonSkins[Skin], 'None'))
			{
				// End:0x2EA
				if(ParseSkin(string(P.ChameleonSkins[Skin]), UniqueID, Gender, Race, Body, MeshName))
				{
					// End:0x161
					if(bDoValidation)
					{
						// End:0x151
						if(__NFUN_114__(DynamicLoadObject(string(P.ChameleonSkins[Skin]), Class'Engine.Material', true), none))
						{
							__NFUN_232__(__NFUN_112__(__NFUN_112__("Couldn't find skin '", string(P.ChameleonSkins[Skin])), "'"));
						}
						GetMesh(P, MeshName);
					}
					// End:0x2E7
					if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_154__(int(ReqGender), int(0)), __NFUN_154__(int(ReqGender), int(Gender))), __NFUN_132__(__NFUN_154__(int(ReqRace), int(0)), __NFUN_154__(int(ReqRace), int(Race)))), __NFUN_132__(__NFUN_154__(int(ReqBody), int(0)), __NFUN_154__(int(ReqBody), int(Body)))))
					{
						// End:0x2E7
						if(__NFUN_150__(SkinRefCounts[UniqueID], LowestRefCount))
						{
							// End:0x2E7
							if(__NFUN_132__(__NFUN_119__(P.HeadSkin, none), heads.Find(P, Gender, Race, Body, FoundHeadSkin, FoundHeadMesh, FoundHeadID)))
							{
								LowestRefCount = SkinRefCounts[UniqueID];
								LowestSkin = Skin;
								LowestUniqueID = UniqueID;
								LowestGender = Gender;
								LowestRace = Race;
								LowestBody = Body;
								LowestMeshName = MeshName;
								// End:0x2C6
								if(__NFUN_119__(P.HeadSkin, none))
								{
									LowestHeadSkin = P.HeadSkin;
									LowestHeadMesh = P.HeadMesh;									
								}
								else
								{
									LowestHeadSkin = FoundHeadSkin;
									LowestHeadMesh = FoundHeadMesh;
								}
								LowestHeadID = FoundHeadID;
							}
						}
					}
					// [Explicit Continue]
					goto J0x336;
				}
				__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Couldn't parse info from skin ", string(P.ChameleonSkins[Skin])), " for "), string(P)));
			}
			J0x336:

			__NFUN_165__(Skin);
			// [Loop Continue]
			goto J0x5C;
		}
		// End:0x425
		if(__NFUN_153__(LowestSkin, 0))
		{
			SkinName = P.ChameleonSkins[LowestSkin];
			// End:0x3DA
			if(UseSkin(P, string(SkinName), LowestGender, LowestRace, LowestBody, LowestMeshName))
			{
				__NFUN_165__(SkinRefCounts[LowestUniqueID]);
				SkinNames[LowestUniqueID] = SkinName;
				heads.Assign(P, LowestHeadSkin, LowestHeadMesh, LowestHeadID);
				bSuccess = true;				
			}
			else
			{
				__NFUN_232__("Couldn't use skin, checking for another one...");
				SkinRefCounts[LowestUniqueID] = 10000;
				bTryAgain = true;
			}
		}
		// End:0x37
		if(!(__NFUN_242__(bTryAgain, false)))
			goto J0x37;		
	}
	else
	{
		__NFUN_232__(__NFUN_112__("No ChameleonSkins defined for ", string(P)));
	}
	// End:0x47F
	if(bDoValidation)
	{
		__NFUN_231__(__NFUN_168__(string(self), "Validation end"));
	}
	return bSuccess;
	return;
}
