Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.ShowMessage'
function ShowMessage()
{
	local @NULL Response;

	Response.Subst("Title", Title);
	Response.Subst("Message", Message);
	Response.IncludeUHTM(__NFUN_112__(MessagePage, htm));
	return;
}
