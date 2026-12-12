Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamVoicePack.Timer'
function Timer()
{
	local name messagetype;

	PlayerOwner = PlayerController(Owner);
	// End:0xAA
	if(bDelayedResponse)
	{
		bDelayedResponse = false;
		// End:0xAA
		if(__NFUN_119__(PlayerOwner, none))
		{
			// End:0x81
			if(__NFUN_130__(PlayerOwner.GameReplicationInfo.bTeamGame, __NFUN_114__(PlayerOwner.PlayerReplicationInfo.Team, DelayedSender.Team)))
			{
				messagetype = 'TeamSay';				
			}
			else
			{
				messagetype = 'Say';
			}
			PlayerOwner.TeamMessage(DelayedSender, DelayedResponse, messagetype);
		}
	}
	// End:0x187
	if(__NFUN_119__(Phrase[PhraseNum], none))
	{
		// End:0x14E
		if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, PlayerOwner.LastPlaySound), float(2)))
		{
			// End:0x128
			if(__NFUN_119__(PlayerOwner.ViewTarget, none))
			{
				PlayerOwner.ViewTarget.__NFUN_264__(Phrase[PhraseNum], 6, 16.0000000,,, Pitch, false);				
			}
			else
			{
				PlayerOwner.__NFUN_264__(Phrase[PhraseNum], 6, 16.0000000,,, Pitch, false);
			}
		}
		// End:0x168
		if(__NFUN_114__(Phrase[__NFUN_146__(PhraseNum, 1)], none))
		{
			__NFUN_279__();			
		}
		else
		{
			__NFUN_280__(GetSoundDuration(Phrase[PhraseNum]), false);
			__NFUN_165__(PhraseNum);
		}		
	}
	else
	{
		__NFUN_279__();
	}
	return;
}
