Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.SendMessage'
function SendMessage()
{
	local @NULL Recipient;

	// End:0x45
	if(__NFUN_130__(__NFUN_130__(__NFUN_254__(messagetype, OldMessageType), __NFUN_154__(int(MessageID), OldMessageID)), __NFUN_176__(__NFUN_175__(Level.TimeSeconds, OldMessageTime), Wait)))
	{
		return;
	}
	// End:0x7F
	if(__NFUN_132__(Level.Game.bGameEnded, Level.Game.bWaitingToStartMatch))
	{
		return;
	}
	OldMessageID = int(MessageID);
	OldMessageType = messagetype;
	SendVoiceMessage(PlayerReplicationInfo, Recipient, messagetype, MessageID, BroadcastType);
	return;
}
