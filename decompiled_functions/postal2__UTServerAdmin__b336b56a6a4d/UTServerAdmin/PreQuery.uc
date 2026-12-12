Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.PreQuery'
event PreQuery()
{
	local @NULL Request;

	// End:0x57
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Level, none), __NFUN_114__(Level.Game, none)), __NFUN_114__(Level.Game.AccessControl, none)))
	{
		ShowMessage(Response, Error, ErrorAuthenticating);
		return false;
	}
	// End:0xB9
	if(__NFUN_114__(Spectator, none))
	{
		// End:0x87
		if(__NFUN_119__(SpectatorType, none))
		{
			Spectator = Level.__NFUN_278__(SpectatorType);			
		}
		else
		{
			Spectator = Level.__NFUN_278__(Class'UTServerAdmin.UTServerAdminSpectator');
		}
		// End:0xB9
		if(__NFUN_119__(Spectator, none))
		{
			Spectator.Server = self;
		}
	}
	// End:0xDB
	if(__NFUN_114__(Spectator, none))
	{
		ShowMessage(Response, Error, ErrorAuthenticating);
		return false;
	}
	// End:0x147
	if(__NFUN_132__(__NFUN_130__(__NFUN_123__(AdminUsername, ""), __NFUN_123__(__NFUN_235__(Request.Username), __NFUN_235__(AdminUsername))), __NFUN_130__(__NFUN_123__(AdminPassword, ""), __NFUN_123__(__NFUN_235__(Request.Password), __NFUN_235__(AdminPassword)))))
	{
		Response.FailAuthentication(AdminRealm);
		return false;
	}
	Resp = Response;
	return true;
	return;
}
