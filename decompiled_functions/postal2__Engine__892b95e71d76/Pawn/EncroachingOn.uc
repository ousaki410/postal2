Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.EncroachingOn'
event EncroachingOn()
{
	local @NULL Other;

	// End:0x14
	if(Other.bWorldGeometry)
	{
		return true;
	}
	// End:0x54
	if(__NFUN_130__(__NFUN_132__(__NFUN_132__(__NFUN_114__(Controller, none), __NFUN_129__(Controller.bIsPlayer)), bWarping), __NFUN_119__(Pawn(Other), none)))
	{
		return true;
	}
	return false;
	return;
}
