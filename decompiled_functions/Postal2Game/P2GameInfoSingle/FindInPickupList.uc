Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.FindInPickupList'
function FindInPickupList()
{
	local @NULL DelMe;

	i = 0;
	J0x07:

	// End:0x103 [Loop If]
	if(__NFUN_150__(i, TheGameState.GottenPickups.Length))
	{
		// End:0x8B
		if(__NFUN_151__(LoopCount, 5000))
		{
			__NFUN_232__(__NFUN_112__(string(self), "FindInPickupList(): HIT COUNT BREAKING.... INFINITE LOOP STOPPED"));
			TheGameState.GottenPickups.Length = 0;
			return;
		}
		__NFUN_165__(LoopCount);
		// End:0xF9
		if(__NFUN_130__(__NFUN_254__(TheGameState.GottenPickups[i].PickupName, DelMe.Name), __NFUN_124__(TheGameState.GottenPickups[i].LevelName, Lname)))
		{
			DelMe.__NFUN_279__();
			DelMe = none;
			// [Explicit Break]
			goto J0x103;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0x103:

	return;
}
