Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamVoicePack.PlayerSpeech'
function PlayerSpeech()
{
	local name Type;

	switch(Type)
	{
		// End:0x24
		case 'ACK':
			SendMode = 'Team';
			Recipient = none;
			// End:0x1DF
			break;
		// End:0x41
		case 'FRIENDLYFIRE':
			SendMode = 'Team';
			Recipient = none;
			// End:0x1DF
			break;
		// End:0x1A2
		case 'ORDER':
			SendMode = 'Team';
			// End:0xAA
			if(__NFUN_154__(Index, 2))
			{
				// End:0x85
				if(Level.Game.__NFUN_303__('CTFGame'))
				{
					Index = 10;
				}
				// End:0xAA
				if(Level.Game.__NFUN_303__('Domination'))
				{
					Index = 11;
				}
			}
			// End:0x19F
			if(PlayerController(Owner).GameReplicationInfo.bTeamGame)
			{
				// End:0xE3
				if(__NFUN_154__(Callsign, -1))
				{
					Recipient = none;					
				}
				else
				{
					C = Level.ControllerList;
					J0xF7:

					// End:0x19F [Loop If]
					if(__NFUN_119__(C, none))
					{
						// End:0x188
						if(__NFUN_130__(__NFUN_130__(C.bIsPlayer, __NFUN_154__(C.PlayerReplicationInfo.TeamID, Callsign)), __NFUN_114__(C.PlayerReplicationInfo.Team, PlayerController(Owner).PlayerReplicationInfo.Team)))
						{
							Recipient = C.PlayerReplicationInfo;
							// [Explicit Break]
							goto J0x19F;
						}
						C = C.nextController;
						// [Loop Continue]
						goto J0xF7;
					}
				}
			}
			J0x19F:

			// End:0x1DF
			break;
		// End:0x1BF
		case 'Taunt':
			SendMode = 'Global';
			Recipient = none;
			// End:0x1DF
			break;
		// End:0x1DC
		case 'Other':
			SendMode = 'Team';
			Recipient = none;
			// End:0x1DF
			break;
		// End:0xFFFF
		default:
			break;
	}
	// End:0x20C
	if(__NFUN_129__(PlayerController(Owner).GameReplicationInfo.bTeamGame))
	{
		SendMode = 'Global';
	}
	Controller(Owner).SendVoiceMessage(Pawn(Owner).PlayerReplicationInfo, Recipient, Type, byte(Index), SendMode);
	return;
}
