Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdminSpectator.Dump'
function Dump()
{
	__NFUN_231__("----Begin Dump----");
	// End:0x3F
	if(__NFUN_114__(PlayerReplicationInfo, none))
	{
		__NFUN_231__("NO PLAYER REPLICATION INFO");
	}
	// End:0x55
	if(__NFUN_114__(Pawn, none))
	{
		__NFUN_231__("NO PAWN");
	}
	__NFUN_231__(__NFUN_168__("NextMsg:", string(NextMsg)));
	__NFUN_231__(__NFUN_168__("LastMsg:", string(LastMsg)));
	__NFUN_231__(__NFUN_168__("ReceivedMsgMax:", string(ReceivedMsgMax)));
	__NFUN_231__(__NFUN_168__("Msg[0]", Messages[0]));
	__NFUN_231__(__NFUN_168__("Msg[1]", Messages[1]));
	__NFUN_231__(__NFUN_168__("Msg[2]", Messages[2]));
	__NFUN_231__(__NFUN_168__("Msg[3]", Messages[3]));
	__NFUN_231__(__NFUN_168__("Msg[4]", Messages[4]));
	__NFUN_231__(__NFUN_168__("Msg[5]", Messages[5]));
	return;
}
