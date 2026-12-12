Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.GetFreeMove'
final function GetFreeMove()
{
	local @NULL ReturnValue;

	// End:0xF6
	if(__NFUN_114__(FreeMoves, none))
	{
		S = SavedMoves;
		J0x16:

		// End:0xEA [Loop If]
		if(__NFUN_119__(S, none))
		{
			__NFUN_165__(i);
			// End:0xD3
			if(__NFUN_151__(i, 30))
			{
				first = SavedMoves;
				SavedMoves = SavedMoves.NextMove;
				first.Clear();
				first.NextMove = none;
				J0x72:

				// End:0xCD [Loop If]
				if(__NFUN_119__(SavedMoves, none))
				{
					S = SavedMoves;
					SavedMoves = SavedMoves.NextMove;
					S.Clear();
					S.NextMove = FreeMoves;
					FreeMoves = S;
					// [Loop Continue]
					goto J0x72;
				}
				return first;
			}
			S = S.NextMove;
			// [Loop Continue]
			goto J0x16;
		}
		return __NFUN_278__(Class'Engine.SavedMove');		
	}
	else
	{
		S = FreeMoves;
		FreeMoves = FreeMoves.NextMove;
		S.NextMove = none;
		return S;
	}
	return;
}
