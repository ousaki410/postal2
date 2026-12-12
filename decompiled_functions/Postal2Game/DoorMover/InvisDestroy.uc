Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorMover.InvisDestroy'
function InvisDestroy()
{
	local int i;

	bHidden = true;
	__NFUN_262__(false, false, false);
	bBlockZeroExtentTraces = false;
	bBlockNonZeroExtentTraces = false;
	__NFUN_283__(0.0000000, 0.0000000);
	// End:0x49
	if(__NFUN_119__(Bufferpoint, none))
	{
		Bufferpoint.__NFUN_279__();
		Bufferpoint = none;
	}
	i = 0;
	J0x50:

	// End:0x97 [Loop If]
	if(__NFUN_150__(i, 3))
	{
		// End:0x8D
		if(__NFUN_119__(Boards[i], none))
		{
			Boards[i].__NFUN_279__();
			HasBoard[i] = 0;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x50;
	}
	return;
}
