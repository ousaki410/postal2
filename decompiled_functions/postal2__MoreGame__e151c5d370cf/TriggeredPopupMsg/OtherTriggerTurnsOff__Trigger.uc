Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.TriggeredPopupMsg.OtherTriggerTurnsOff.Trigger'
function Trigger()
{
	local @NULL Other;

	bInitiallyActive = false;
	// End:0x5C
	if(__NFUN_119__(TriggerActor, none))
	{
		// End:0x55
		if(__NFUN_178__(Lifetime, float(0)))
		{
			P2HUD(P2Player(Pawn(TriggerActor).Controller).myHUD).PopupHudMsg = BlankMessage;
		}
		TriggerActor = none;
	}
	return;
}
