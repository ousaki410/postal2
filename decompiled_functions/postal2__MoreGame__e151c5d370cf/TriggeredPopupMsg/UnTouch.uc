Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.TriggeredPopupMsg.UnTouch'
function UnTouch()
{
	local @NULL Other;

	super.UnTouch(Other);
	// End:0x63
	if(__NFUN_114__(TriggerActor, Other))
	{
		TriggerActor = none;
		// End:0x63
		if(__NFUN_178__(Lifetime, float(0)))
		{
			P2HUD(P2Player(Pawn(Other).Controller).myHUD).PopupHudMsg = BlankMessage;
		}
	}
	return;
}
