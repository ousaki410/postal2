Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.TestInfo.TestStructBools'
function TestStructBools()
{
	assert(__NFUN_242__(ST.b1, false));
	assert(__NFUN_242__(ST.b2, false));
	assert(__NFUN_242__(ST.b3, false));
	ST.b1 = true;
	assert(__NFUN_242__(ST.b1, true));
	assert(__NFUN_242__(ST.b2, false));
	assert(__NFUN_242__(ST.b3, false));
	ST.b2 = true;
	assert(__NFUN_242__(ST.b1, true));
	assert(__NFUN_242__(ST.b2, true));
	assert(__NFUN_242__(ST.b3, false));
	ST.b3 = true;
	assert(__NFUN_242__(ST.b1, true));
	assert(__NFUN_242__(ST.b2, true));
	assert(__NFUN_242__(ST.b3, true));
	ST.b1 = false;
	ST.b2 = false;
	ST.b3 = false;
	return;
}
