Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryDefaultsIPPolicy'
function QueryDefaultsIPPolicy()
{
	local @NULL Request;

	// End:0x13D
	if(__NFUN_123__(Request.GetVariable("Update"), ""))
	{
		i = int(Request.GetVariable("PolicyNo", "-1"));
		// End:0x9E
		if(__NFUN_154__(i, -1))
		{
			i = 0;
			J0x59:

			// End:0x9E [Loop If]
			if(__NFUN_130__(__NFUN_150__(i, 50), __NFUN_123__(Level.Game.AccessControl.IPPolicies[i], "")))
			{
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x59;
			}
		}
		// End:0x10A
		if(__NFUN_150__(i, 50))
		{
			Level.Game.AccessControl.IPPolicies[i] = __NFUN_112__(__NFUN_112__(Request.GetVariable("AcceptDeny"), ","), Request.GetVariable("IPMask"));
		}
		Level.Game.__NFUN_536__();
		Level.Game.AccessControl.__NFUN_536__();
	}
	// End:0x290
	if(__NFUN_123__(Request.GetVariable("Delete"), ""))
	{
		i = int(Request.GetVariable("PolicyNo", "-1"));
		// End:0x290
		if(__NFUN_151__(i, 0))
		{
			i = i;
			J0x196:

			// End:0x22B [Loop If]
			if(__NFUN_130__(__NFUN_150__(i, 49), __NFUN_123__(Level.Game.AccessControl.IPPolicies[i], "")))
			{
				Level.Game.AccessControl.IPPolicies[i] = Level.Game.AccessControl.IPPolicies[__NFUN_146__(i, 1)];
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x196;
			}
			// End:0x25D
			if(__NFUN_154__(i, 49))
			{
				Level.Game.AccessControl.IPPolicies[49] = "";
			}
			Level.Game.__NFUN_536__();
			Level.Game.AccessControl.__NFUN_536__();
		}
	}
	Response.IncludeUHTM(__NFUN_112__(__NFUN_112__(DefaultsIPPolicyPage, "-h"), htm));
	i = 0;
	J0x2B8:

	// End:0x48A [Loop If]
	if(__NFUN_130__(__NFUN_150__(i, 50), __NFUN_123__(Level.Game.AccessControl.IPPolicies[i], "")))
	{
		j = __NFUN_126__(Level.Game.AccessControl.IPPolicies[i], ",");
		// End:0x3A0
		if(__NFUN_124__(__NFUN_128__(Level.Game.AccessControl.IPPolicies[i], j), "DENY"))
		{
			Response.Subst("AcceptCheck", "");
			Response.Subst("DenyCheck", "checked");			
		}
		else
		{
			Response.Subst("AcceptCheck", "checked");
			Response.Subst("DenyCheck", "");
		}
		Response.Subst("IPMask", __NFUN_127__(Level.Game.AccessControl.IPPolicies[i], __NFUN_146__(j, 1)));
		Response.Subst("PostAction", __NFUN_112__(__NFUN_112__(DefaultsIPPolicyPage, "?PolicyNo="), string(i)));
		Response.IncludeUHTM(__NFUN_112__(__NFUN_112__(DefaultsIPPolicyPage, "-d"), htm));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x2B8;
	}
	Response.Subst("PostAction", DefaultsIPPolicyPage);
	Response.IncludeUHTM(__NFUN_112__(__NFUN_112__(DefaultsIPPolicyPage, "-f"), htm));
	return;
}
