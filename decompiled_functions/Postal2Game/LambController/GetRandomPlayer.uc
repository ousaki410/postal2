Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.GetRandomPlayer'
function GetRandomPlayer()
{
	local @NULL ReturnValue;

	// End:0x53
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), __NFUN_119__(P2GameInfo(Level.Game), none)))
	{
		ThisPlayer = P2GameInfo(Level.Game).xGetValidPlayerFor(self);
	}
	// End:0x64
	if(__NFUN_119__(ThisPlayer, none))
	{
		return ThisPlayer;
	}
	// End:0xAD
	foreach __NFUN_304__(Class'Postal2Game.P2Player', CheckP)
	{
		// End:0xAC
		if(__NFUN_119__(CheckP, none))
		{
			// End:0x95
			if(__NFUN_114__(firstp, none))
			{
				firstp = CheckP;
			}
			// End:0xAC
			if(__NFUN_178__(__NFUN_195__(), 0.3000000))
			{
				keepp = CheckP;
			}
		}		
	}	
	// End:0x112
	if(__NFUN_154__(P2GameInfo(Level.Game).LogStates, 1))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(Pawn), " get me a random player "), string(keepp)), " first "), string(firstp)));
	}
	// End:0x126
	if(__NFUN_114__(keepp, none))
	{
		return firstp;		
	}
	else
	{
		return keepp;
	}
	return;
}
