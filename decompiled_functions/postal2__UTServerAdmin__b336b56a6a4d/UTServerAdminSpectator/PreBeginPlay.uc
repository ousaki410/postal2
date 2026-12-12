Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdminSpectator.PreBeginPlay'
event PreBeginPlay()
{
	super(Controller).PreBeginPlay();
	NextMsg = 0;
	LastMsg = 0;
	// End:0x2C
	if(__NFUN_150__(int(ReceivedMsgMax), 10))
	{
		ReceivedMsgMax = 10;
	}
	Messages.Length = int(ReceivedMsgMax);
	return;
}
