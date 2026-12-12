Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.CleanOutSavedMoves'
function CleanOutSavedMoves()
{
	local @NULL Next;

	J0x00:
	// End:0x39 [Loop If]
	if(__NFUN_119__(SavedMoves, none))
	{
		Next = SavedMoves.NextMove;
		SavedMoves.__NFUN_279__();
		SavedMoves = Next;
		// [Loop Continue]
		goto J0x00;
	}
	// End:0x57
	if(__NFUN_119__(PendingMove, none))
	{
		PendingMove.__NFUN_279__();
		PendingMove = none;
	}
	return;
}
