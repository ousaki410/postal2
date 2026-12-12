Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.TestInfo.TestContinueForEach'
function TestContinueForEach()
{
	local @NULL A;

	__NFUN_231__("TestContinue");
	// End:0x4F
	foreach __NFUN_304__(Class'Engine.Actor', A)
	{
		__NFUN_231__(__NFUN_112__("actor ", string(A)));
		// End:0x47
		if(__NFUN_114__(Light(A), none))
		{
			continue;			
		}
		__NFUN_231__("...");		
	}	
	__NFUN_231__("DoneContinue");
	return;
}
