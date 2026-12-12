Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CheckToDonate.CheckTalkerAttention'
function CheckTalkerAttention()
{
	local byte StateChange;

	// End:0x1B
	if(__NFUN_114__(Pawn(Focus), none))
	{
		bStopListening = true;		
	}
	else
	{
		// End:0x52
		if(__NFUN_177__(__NFUN_225__(__NFUN_216__(Focus.Location, MyPawn.Location)), float(600)))
		{
			bStopListening = true;			
		}
		else
		{
			// End:0x77
			if(__NFUN_129__(CanSeePawn(Pawn(Focus), MyPawn)))
			{
				bStopListening = true;				
			}
			else
			{
				p2p = P2Player(Pawn(Focus).Controller);
				// End:0xBE
				if(__NFUN_132__(__NFUN_114__(p2p, none), __NFUN_129__(p2p.ClipboardReady())))
				{
					bStopListening = true;
				}
			}
		}
	}
	// End:0xDB
	if(bStopListening)
	{
		StateChange = 1;
		UnhookFocus();
		DecideNextState();
	}
	return;
}
