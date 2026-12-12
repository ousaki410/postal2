Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdminSpectator.AddMessage'
function AddMessage()
{
	local @NULL PRI;

	Messages[int(NextMsg)] = FormatMessage(PRI, S, Type);
	__NFUN_139__(NextMsg);
	// End:0x45
	if(__NFUN_153__(int(NextMsg), int(ReceivedMsgMax)))
	{
		NextMsg = 0;
	}
	// End:0x5F
	if(__NFUN_154__(int(NextMsg), int(LastMsg)))
	{
		__NFUN_139__(LastMsg);
	}
	// End:0x7A
	if(__NFUN_153__(int(LastMsg), int(ReceivedMsgMax)))
	{
		LastMsg = 0;
	}
	return;
}
