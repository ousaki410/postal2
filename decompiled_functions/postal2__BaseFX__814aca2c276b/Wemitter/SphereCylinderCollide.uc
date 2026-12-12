Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.Wemitter.SphereCylinderCollide'
function SphereCylinderCollide()
{
	local @NULL ballpt;

	startxy.X = ballpt.X;
	startxy.Y = ballpt.Y;
	Locxy.X = Other.Location.X;
	Locxy.Y = Other.Location.Y;
	// End:0xCD
	if(__NFUN_130__(__NFUN_178__(__NFUN_225__(__NFUN_216__(startxy, Locxy)), __NFUN_174__(ballrad, Other.CollisionRadius)), __NFUN_178__(__NFUN_186__(__NFUN_175__(ballpt.Z, Other.Location.Z)), __NFUN_174__(ballrad, Other.CollisionHeight))))
	{
		return true;
	}
	return false;
	return;
}
