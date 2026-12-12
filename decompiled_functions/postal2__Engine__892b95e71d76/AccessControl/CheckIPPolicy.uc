Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AccessControl.CheckIPPolicy'
function CheckIPPolicy()
{
	local string Address;

	j = __NFUN_126__(Address, ":");
	// End:0x31
	if(__NFUN_155__(j, -1))
	{
		Address = __NFUN_128__(Address, j);
	}
	bAcceptAddress = true;
	i = 0;
	J0x40:

	// End:0x17E [Loop If]
	if(__NFUN_130__(__NFUN_150__(i, 50), __NFUN_123__(IPPolicies[i], "")))
	{
		j = __NFUN_126__(IPPolicies[i], ",");
		// End:0x88
		if(__NFUN_154__(j, -1))
		{
			// [Explicit Continue]
			goto J0x174;
		}
		Policy = __NFUN_128__(IPPolicies[i], j);
		Mask = __NFUN_127__(IPPolicies[i], __NFUN_146__(j, 1));
		// End:0xD8
		if(__NFUN_124__(Policy, "ACCEPT"))
		{
			bAcceptPolicy = true;			
		}
		else
		{
			// End:0xF3
			if(__NFUN_124__(Policy, "DENY"))
			{
				bAcceptPolicy = false;				
			}
			else
			{
				// [Explicit Continue]
				goto J0x174;
			}
		}
		j = __NFUN_126__(Mask, "*");
		// End:0x14D
		if(__NFUN_155__(j, -1))
		{
			// End:0x14A
			if(__NFUN_122__(__NFUN_128__(Mask, j), __NFUN_128__(Address, j)))
			{
				bAcceptAddress = bAcceptPolicy;
				LastMatchingPolicy = i;
			}
			// [Explicit Continue]
			goto J0x174;
		}
		// End:0x174
		if(__NFUN_122__(Mask, Address))
		{
			bAcceptAddress = bAcceptPolicy;
			LastMatchingPolicy = i;
		}
		J0x174:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x40;
	}
	// End:0x1CB
	if(__NFUN_129__(bAcceptAddress))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Denied connection for ", Address), " with IP policy "), IPPolicies[LastMatchingPolicy]));
	}
	return bAcceptAddress;
	return;
}
