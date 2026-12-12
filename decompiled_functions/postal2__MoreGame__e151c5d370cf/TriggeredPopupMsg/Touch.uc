Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.TriggeredPopupMsg.Touch'
function Touch()
{
	local @NULL Other;

	// End:0xAD
	if(IsRelevant(Other))
	{
		TriggerActor = Other;
		// End:0x78
		if(__NFUN_177__(Lifetime, float(0)))
		{
			Messages.Insert(0, 1);
			Messages[0] = Message;
			P2HUD(P2Player(Pawn(Other).Controller).myHUD).AddHudMsgs(Messages, Lifetime);			
		}
		else
		{
			P2HUD(P2Player(Pawn(Other).Controller).myHUD).PopupHudMsg = Message;
		}
	}
	return;
}
