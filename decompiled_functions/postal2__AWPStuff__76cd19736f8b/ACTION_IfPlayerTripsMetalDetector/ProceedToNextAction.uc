Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ACTION_IfPlayerTripsMetalDetector.ProceedToNextAction'
function ProceedToNextAction()
{
	local @NULL C;

	UseGame = P2GameInfoSingle(C.Level.Game);
	// End:0x11F
	if(__NFUN_119__(UseGame, none))
	{
		PlayerC = UseGame.GetPlayer();
		// End:0x61
		if(__NFUN_119__(PlayerC, none))
		{
			P = PlayerC.Pawn;
		}
		// End:0xEE
		if(__NFUN_130__(__NFUN_119__(PlayerC, none), __NFUN_119__(P, none)))
		{
			Inv = P.Inventory;
			J0x8D:

			// End:0xC1 [Loop If]
			if(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_129__(IsMetal(Inv))))
			{
				Inv = Inv.Inventory;
				// [Loop Continue]
				goto J0x8D;
			}
			// End:0xDE
			if(__NFUN_114__(Inv, none))
			{
				bResult = __NFUN_129__(Is);				
			}
			else
			{
				bResult = Is;
			}			
		}
		else
		{
			__NFUN_232__("PlayerController or player pawn not valid!");
		}		
	}
	else
	{
		__NFUN_232__("GameInfo not valid!");
	}
	__NFUN_161__(C.ActionNum, 1);
	// End:0x15D
	if(__NFUN_129__(bResult))
	{
		ProceedToSectionEnd(C);
	}
	return;
}
