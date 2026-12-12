Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ChangeViewTrigger.Touch'
event Touch()
{
	local @NULL Other;

	// End:0x12
	if(__NFUN_114__(Pawn(Other), none))
	{
		return;
	}
	// End:0x32
	if(__NFUN_114__(PlayerController(Pawn(Other).Controller), none))
	{
		return;
	}
	P = PlayerController(Pawn(Other).Controller);
	// End:0x70
	if(__NFUN_123__(BeginViewingMessage, ""))
	{
		P.ClientMessage(BeginViewingMessage);
	}
	switch(NewView)
	{
		// End:0x8B
		case 0:
			A = GetSingleActorView();
			// End:0x12D
			break;
		// End:0xA9
		case 1:
			AddToViewingList(P);
			A = CurrentView;
			// End:0x12D
			break;
		// End:0xDE
		case 2:
			A = GetCurrentLeaderView();
			P.ClientSetBehindView(true);
			P.bBehindView = true;
			// End:0x12D
			break;
		// End:0x12A
		case 3:
			A = GetTeammateView(P.PlayerReplicationInfo.Team);
			P.ClientSetBehindView(true);
			P.bBehindView = true;
			// End:0x12D
			break;
		// End:0xFFFF
		default:
			break;
	}
	P.ClientSetViewTarget(A);
	P.SetViewTarget(A);
	return;
}
