Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.AddBot'
function AddBot()
{
	local @NULL B;

	// End:0x16
	if(__NFUN_114__(B.Squad, self))
	{
		return;
	}
	// End:0x47
	if(__NFUN_119__(B.Squad, none))
	{
		B.Squad.RemoveBot(B);
	}
	__NFUN_165__(Size);
	B.NextSquadMember = SquadMembers;
	SquadMembers = B;
	B.Squad = self;
	// End:0xB4
	if(__NFUN_119__(MpPlayerReplicationInfo(B.PlayerReplicationInfo), none))
	{
		MpPlayerReplicationInfo(B.PlayerReplicationInfo).Squad = self;
	}
	return;
}
