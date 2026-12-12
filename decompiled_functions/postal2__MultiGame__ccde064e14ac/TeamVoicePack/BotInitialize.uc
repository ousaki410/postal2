Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamVoicePack.BotInitialize'
function BotInitialize()
{
	local @NULL Sender;

	// End:0x29
	if(__NFUN_254__(messagetype, 'ACK'))
	{
		SetAckMessage(__NFUN_167__(numAcks), Recipient, MessageSound);		
	}
	else
	{
		__NFUN_280__(0.1000000, false);
		// End:0xB3
		if(__NFUN_119__(Recipient, none))
		{
			// End:0x98
			if(__NFUN_130__(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)), __NFUN_154__(Recipient.TeamID, 0)))
			{
				Phrase[0] = NameSound[Recipient.Team.TeamIndex];
				M = 1;
			}
			DelayedResponse = __NFUN_112__(GetCallSign(Recipient), CommaText);			
		}
		else
		{
			M = 0;
		}
		// End:0xE3
		if(__NFUN_254__(messagetype, 'FRIENDLYFIRE'))
		{
			SetFFireMessage(__NFUN_167__(numFFires), Recipient, MessageSound);			
		}
		else
		{
			// End:0x11D
			if(__NFUN_132__(__NFUN_254__(messagetype, 'AUTOTAUNT'), __NFUN_254__(messagetype, 'Taunt')))
			{
				SetTauntMessage(int(messageIndex), Recipient, MessageSound);				
			}
			else
			{
				// End:0x146
				if(__NFUN_254__(messagetype, 'ORDER'))
				{
					SetOrderMessage(int(messageIndex), Recipient, MessageSound);					
				}
				else
				{
					SetOtherMessage(int(messageIndex), Recipient, MessageSound);
				}
			}
		}
		Phrase[M] = MessageSound;
	}
	return;
}
