Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdminSpectator.NextMessage'
function NextMessage()
{
	local int Msg;

	// End:0x14
	if(__NFUN_154__(Msg, int(NextMsg)))
	{
		return "";
	}
	Str = Messages[Msg];
	__NFUN_165__(Msg);
	// End:0x44
	if(__NFUN_153__(Msg, int(ReceivedMsgMax)))
	{
		Msg = 0;
	}
	return Str;
	return;
}
