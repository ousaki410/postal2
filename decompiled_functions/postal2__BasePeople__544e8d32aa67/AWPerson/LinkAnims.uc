Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.LinkAnims'
simulated function LinkAnims()
{
	local int i;

	// End:0x0B
	if(bInitialSetup)
	{
		return;
	}
	i = 0;
	J0x12:

	// End:0x3D [Loop If]
	if(__NFUN_150__(i, ExtraAnims.Length))
	{
		LinkSkelAnim(ExtraAnims[i]);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x12;
	}
	LinkSkelAnim(AW_SPMeshAnim);
	LinkSkelAnim(GetDefaultAnim(SkeletalMesh(Mesh)));
	LinkSkelAnim(CoreMeshAnim);
	// End:0x87
	if(__NFUN_154__(int(CharacterType), int(4)))
	{
		LinkSkelAnim(PLAnims_Mini);		
	}
	else
	{
		// End:0x9E
		if(bIsFat)
		{
			LinkSkelAnim(PLAnims_Fat);			
		}
		else
		{
			LinkSkelAnim(PLAnims);
		}
	}
	return;
}
