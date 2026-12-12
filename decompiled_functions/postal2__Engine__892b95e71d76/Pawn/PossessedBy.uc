Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.PossessedBy'
function PossessedBy()
{
	local @NULL C;

	Controller = C;
	NetPriority = 3.0000000;
	// End:0x52
	if(__NFUN_119__(C.PlayerReplicationInfo, none))
	{
		PlayerReplicationInfo = C.PlayerReplicationInfo;
		OwnerName = PlayerReplicationInfo.PlayerName;
	}
	// End:0x90
	if(C.__NFUN_303__('PlayerController'))
	{
		// End:0x87
		if(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)))
		{
			RemoteRole = ROLE_AutonomousProxy;
		}
		BecomeViewTarget();		
	}
	else
	{
		RemoteRole = default.RemoteRole;
	}
	__NFUN_272__(Controller);
	EyeHeight = BaseEyeHeight;
	ChangeAnimation();
	return;
}
