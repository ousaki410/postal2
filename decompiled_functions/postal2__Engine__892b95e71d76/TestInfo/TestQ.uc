Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.TestInfo.TestQ'
function TestQ()
{
	local @NULL V;

	V.X = 2.0000000;
	V.Y = 3.0000000;
	V.Z = 4.0000000;
	assert(__NFUN_217__(V, vect(2.0000000, 3.0000000, 4.0000000)));
	assert(__NFUN_180__(V.Z, float(4)));
	assert(__NFUN_180__(V.Y, float(3)));
	assert(__NFUN_180__(V.X, float(2)));
	return;
}
