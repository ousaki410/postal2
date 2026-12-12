Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AccessControl.KickBan'
function KickBan()
{
	local string S;

	// End:0x142
	foreach __NFUN_313__(Class'Engine.PlayerController', P)
	{
		// End:0x141
		if(__NFUN_130__(__NFUN_124__(P.PlayerReplicationInfo.PlayerName, S), __NFUN_119__(NetConnection(P.Player), none)))
		{
			IP = P.GetPlayerNetworkAddress();
			// End:0x111
			if(__NFUN_130__(CheckIPPolicy(IP), __NFUN_129__(IsAdmin(P))))
			{
				IP = __NFUN_128__(IP, __NFUN_126__(IP, ":"));
				__NFUN_231__(__NFUN_112__("Adding IP Ban for: ", IP));
				j = 0;
				J0xBD:

				// End:0xE8 [Loop If]
				if(__NFUN_150__(j, 50))
				{
					// End:0xDE
					if(__NFUN_122__(IPPolicies[j], ""))
					{
						// [Explicit Break]
						goto J0xE8;
					}
					__NFUN_165__(j);
					// [Loop Continue]
					goto J0xBD;
				}
				J0xE8:

				// End:0x10E
				if(__NFUN_150__(j, 50))
				{
					IPPolicies[j] = __NFUN_112__("DENY,", IP);
				}
				__NFUN_536__();
			}
			// End:0x13E
			if(__NFUN_129__(IsAdmin(P)))
			{
				Kick(P.PlayerReplicationInfo.PlayerName);
			}			
			return;
		}		
	}	
	return;
}
