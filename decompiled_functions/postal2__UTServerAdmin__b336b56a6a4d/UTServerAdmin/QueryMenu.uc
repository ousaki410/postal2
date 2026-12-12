Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryMenu'
function QueryMenu()
{
	local @NULL Request;

	Response.Subst("CurrentBG", DefaultBG);
	Response.Subst("DefaultsBG", DefaultBG);
	switch(Request.GetVariable("Group", DefaultsPage))
	{
		// End:0x86
		case CurrentPage:
			Response.Subst("CurrentBG", HighlightedBG);
			// End:0xB4
			break;
		// End:0xB1
		case DefaultsPage:
			Response.Subst("DefaultsBG", HighlightedBG);
			// End:0xB4
			break;
		// End:0xFFFF
		default:
			break;
	}
	Response.Subst("CurrentURI", __NFUN_112__(__NFUN_112__(RootPage, "?Group="), CurrentPage));
	Response.Subst("DefaultsURI", __NFUN_112__(__NFUN_112__(RootPage, "?Group="), DefaultsPage));
	Response.IncludeUHTM(__NFUN_112__(MenuPage, htm));
	Response.ClearSubst();
	return;
}
