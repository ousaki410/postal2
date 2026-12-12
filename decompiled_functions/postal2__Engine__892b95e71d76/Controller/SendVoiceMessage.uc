Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Controller.SendVoiceMessage'
function SendVoiceMessage()
{
	local @NULL Sender;

	// End:0x2A
	if(__NFUN_176__(__NFUN_175__(Level.TimeSeconds, OldMessageTime), 2.5000000))
	{
		bNoSpeak = true;		
	}
	else
	{
		OldMessageTime = Level.TimeSeconds;
	}
	P = Level.ControllerList;
	J0x52:

	// End:0x183 [Loop If]
	if(__NFUN_119__(P, none))
	{
		// End:0x11C
		if(__NFUN_119__(PlayerController(P), none))
		{
			// End:0x119
			if(__NFUN_129__(bNoSpeak))
			{
				// End:0xCC
				if(__NFUN_132__(__NFUN_254__(BroadcastType, 'Global'), __NFUN_129__(Level.Game.bTeamGame)))
				{
					P.ClientVoiceMessage(Sender, Recipient, messagetype, MessageID);					
				}
				else
				{
					// End:0x119
					if(__NFUN_114__(Sender.Team, P.PlayerReplicationInfo.Team))
					{
						P.ClientVoiceMessage(Sender, Recipient, messagetype, MessageID);
					}
				}
			}			
		}
		else
		{
			// End:0x16C
			if(__NFUN_132__(__NFUN_114__(P.PlayerReplicationInfo, Recipient), __NFUN_130__(__NFUN_254__(messagetype, 'ORDER'), __NFUN_114__(Recipient, none))))
			{
				P.BotVoiceMessage(messagetype, MessageID, self);
			}
		}
		P = P.nextController;
		// [Loop Continue]
		goto J0x52;
	}
	return;
}
