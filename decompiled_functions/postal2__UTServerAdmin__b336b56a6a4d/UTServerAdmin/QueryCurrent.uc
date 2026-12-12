Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryCurrent'
function QueryCurrent()
{
	local @NULL Request;

	Page = Request.GetVariable("Page", CurrentGamePage);
	GameType = Request.GetVariable("GameType", string(Level.Game.Class));
	Response.Subst("IndexURI", __NFUN_112__(__NFUN_112__(CurrentMenuPage, "?Page="), Page));
	Response.Subst("MainURI", __NFUN_112__(__NFUN_112__(Page, "?GameType="), GameType));
	Response.IncludeUHTM(__NFUN_112__(CurrentPage, htm));
	Response.ClearSubst();
	return;
}
