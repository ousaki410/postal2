Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:229 Names Offset:64 Exports Count:111 Exports Offset:21970 Imports Count:92 Imports Offset:21161
GUID:D0390EC149925878BD90B2ADAE8E6858
Generations Count:1
Performing command: 'obj decompile RevSkr01.WormsControl.generatelocation'
function generatelocation()
{
	local @NULL ReturnValue;

	Result.X = __NFUN_174__(__NFUN_169__(maxradius), float(__NFUN_167__(int(__NFUN_171__(maxradius, float(2))))));
	Result.Y = __NFUN_174__(__NFUN_169__(maxradius), float(__NFUN_167__(int(__NFUN_171__(maxradius, float(2))))));
	Result.Z = Location.Z;
	return Result;
	return;
}
