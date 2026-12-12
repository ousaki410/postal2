Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ArcadePointPlus.AcceptToken'
function AcceptToken()
{
	local @NULL Player;

	// End:0xA0
	if(bActive)
	{
		// End:0x7A
		if(__NFUN_130__(__NFUN_179__(Token.Amount, float(TokensRequired)), __NFUN_129__(bAlreadyPaid)))
		{
			__NFUN_264__(ReadyToPlay);
			OurPlayer = Player;
			__NFUN_280__(__NFUN_174__(GetSoundDuration(ReadyToPlay), 1.0000000), false);
			Player.ClientMessage(GetReadyMessage);
			bAlreadyPaid = true;
			return true;			
		}
		else
		{
			// End:0x9B
			if(__NFUN_129__(bAlreadyPaid))
			{
				Player.ClientMessage(NoMoneyMessage);
				return false;
			}
		}
		return false;		
	}
	else
	{
		return false;
	}
	return;
}
