Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTImageServer.Query'
event Query()
{
	local @NULL Request;

	AdminUsername = Class'UTServerAdmin.UTServerAdmin'.default.AdminUsername;
	AdminPassword = Class'UTServerAdmin.UTServerAdmin'.default.AdminPassword;
	AdminRealm = Class'UTServerAdmin.UTServerAdmin'.default.AdminRealm;
	// End:0xA8
	if(__NFUN_132__(__NFUN_130__(__NFUN_123__(AdminUsername, ""), __NFUN_123__(__NFUN_235__(Request.Username), __NFUN_235__(AdminUsername))), __NFUN_130__(__NFUN_123__(AdminPassword, ""), __NFUN_123__(__NFUN_235__(Request.Password), __NFUN_235__(AdminPassword)))))
	{
		Response.FailAuthentication(AdminRealm);
		return;
	}
	super.Query(Request, Response);
	return;
}
