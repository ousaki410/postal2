Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.TestInfo.TestContinueFor'
function TestContinueFor()
{
	local int i;

	__NFUN_231__("TestContinue");
	i = 0;
	J0x17:

	// End:0x76 [Loop If]
	if(__NFUN_150__(i, 20))
	{
		__NFUN_231__(__NFUN_112__("iteration ", string(i)));
		// End:0x65
		if(__NFUN_132__(__NFUN_132__(__NFUN_154__(i, 7), __NFUN_154__(i, 9)), __NFUN_154__(i, 19)))
		{
			// [Explicit Continue]
			goto J0x6C;
		}
		__NFUN_231__("...");
		J0x6C:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x17;
	}
	__NFUN_231__("DoneContinue");
	return;
}
