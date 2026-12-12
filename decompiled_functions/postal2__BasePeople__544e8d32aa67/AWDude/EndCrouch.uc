Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWDude.EndCrouch'
event EndCrouch()
{
	local float HeightAdjust;

	// End:0x17
	if(__NFUN_129__(bUpdateEyeheight))
	{
		__NFUN_184__(EyeHeight, HeightAdjust);
	}
	__NFUN_184__(OldZ, HeightAdjust);
	// End:0x5C
	if(bLeprechaunMode)
	{
		BaseEyeHeight = __NFUN_171__(default.BaseEyeHeight, LeprechaunDrawScale);
		__NFUN_283__(__NFUN_171__(default.CollisionRadius, LeprechaunDrawScale), __NFUN_171__(default.CollisionHeight, LeprechaunDrawScale));		
	}
	else
	{
		BaseEyeHeight = default.BaseEyeHeight;
	}
	SetAnimEndCrouching();
	return;
}
