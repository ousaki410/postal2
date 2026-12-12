Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ChangeViewTrigger.UnTouch'
event UnTouch()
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
	if(__NFUN_123__(EndViewingMessage, ""))
	{
		P.ClientMessage(EndViewingMessage);
	}
	P.ClientSetViewTarget(P.Pawn);
	P.SetViewTarget(P.Pawn);
	P.ClientSetBehindView(false);
	P.bBehindView = false;
	return;
}
