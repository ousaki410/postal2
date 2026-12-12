Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.TestInfo.TestOptionalOut'
function TestOptionalOut()
{
	local int A;

	A = 1;
	B = 2;
	C = 3;
	SubTestOptionalOut(A, B, C);
	assert(__NFUN_154__(A, 2));
	assert(__NFUN_154__(B, 4));
	assert(__NFUN_154__(C, 6));
	SubTestOptionalOut(A, B);
	assert(__NFUN_154__(A, 4));
	assert(__NFUN_154__(B, 8));
	assert(__NFUN_154__(C, 6));
	SubTestOptionalOut(, B, C);
	assert(__NFUN_154__(A, 4));
	assert(__NFUN_154__(B, 16));
	assert(__NFUN_154__(C, 12));
	SubTestOptionalOut();
	assert(__NFUN_154__(A, 4));
	assert(__NFUN_154__(B, 16));
	assert(__NFUN_154__(C, 12));
	SubTestOptionalOut(A, B, C);
	assert(__NFUN_154__(A, 8));
	assert(__NFUN_154__(B, 32));
	assert(__NFUN_154__(C, 24));
	__NFUN_231__("TestOptionalOut ok!");
	return;
}
