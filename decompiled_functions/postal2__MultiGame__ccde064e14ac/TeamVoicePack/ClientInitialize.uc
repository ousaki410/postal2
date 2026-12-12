Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamVoicePack.ClientInitialize'
function ClientInitialize()
{
	local @NULL Sender;

	DelayedSender = Sender;
	bDelayedResponse = true;
	// End:0x41
	if(Sender.bBot)
	{
		BotInitialize(Sender, Recipient, messagetype, messageIndex);
		return;
	}
	__NFUN_280__(0.6000000, false);
	// End:0x73
	if(__NFUN_254__(messagetype, 'ACK'))
	{
		SetClientAckMessage(int(messageIndex), Recipient, MessageSound);		
	}
	else
	{
		// End:0xF4
		if(__NFUN_119__(Recipient, none))
		{
			// End:0xD9
			if(__NFUN_130__(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)), __NFUN_154__(Recipient.TeamID, 0)))
			{
				Phrase[0] = NameSound[Recipient.Team.TeamIndex];
				M = 1;
			}
			DelayedResponse = __NFUN_112__(GetCallSign(Recipient), CommaText);			
		}
		else
		{
			// End:0x142
			if(__NFUN_130__(__NFUN_254__(messagetype, 'Other'), __NFUN_154__(int(messageIndex), 9)))
			{
				Phrase[0] = NameSound[Sender.Team.TeamIndex];
				M = 1;				
			}
			else
			{
				M = 0;
			}
		}
		// End:0x172
		if(__NFUN_254__(messagetype, 'FRIENDLYFIRE'))
		{
			SetClientFFireMessage(int(messageIndex), Recipient, MessageSound);			
		}
		else
		{
			// End:0x19B
			if(__NFUN_254__(messagetype, 'Taunt'))
			{
				SetClientTauntMessage(int(messageIndex), Recipient, MessageSound);				
			}
			else
			{
				// End:0x1CD
				if(__NFUN_254__(messagetype, 'AUTOTAUNT'))
				{
					SetClientTauntMessage(int(messageIndex), Recipient, MessageSound);
					__NFUN_280__(1.0000000, false);					
				}
				else
				{
					// End:0x1F6
					if(__NFUN_254__(messagetype, 'ORDER'))
					{
						SetClientOrderMessage(int(messageIndex), Recipient, MessageSound);						
					}
					else
					{
						SetClientOtherMessage(int(messageIndex), Recipient, MessageSound);
					}
				}
			}
		}
	}
	Phrase[M] = MessageSound;
	return;
}
