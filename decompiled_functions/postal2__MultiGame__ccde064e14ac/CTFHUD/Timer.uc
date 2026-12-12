Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.CTFHUD.Timer'
function Timer()
{
	super(Actor).Timer();
	// End:0x55
	if(__NFUN_132__(__NFUN_114__(PawnOwnerPRI, none), __NFUN_130__(PlayerOwner.IsSpectating(), __NFUN_132__(PlayerOwner.bBehindView, __NFUN_114__(PlayerOwner.ViewTarget, PlayerOwner)))))
	{
		return;
	}
	// End:0x7E
	if(__NFUN_119__(PawnOwnerPRI.HasFlag, none))
	{
		PlayerOwner.ReceiveLocalizedMessage(Class'MultiBase.CTFMessage2', 0);
	}
	// End:0xEC
	if(__NFUN_130__(__NFUN_119__(PlayerOwner.GameReplicationInfo, none), __NFUN_154__(int(PlayerOwner.GameReplicationInfo.FlagState[PlayerOwner.PlayerReplicationInfo.Team.TeamIndex]), int(2))))
	{
		PlayerOwner.ReceiveLocalizedMessage(Class'MultiBase.CTFMessage2', 1);
	}
	return;
}
