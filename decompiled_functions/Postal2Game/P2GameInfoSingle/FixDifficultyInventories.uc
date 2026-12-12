Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.FixDifficultyInventories'
function FixDifficultyInventories()
{
	local @NULL checkpawn;

	__NFUN_231__(__NFUN_112__(string(self), " FixDifficultyInventories"));
	// End:0xEF
	foreach __NFUN_313__(Class'Postal2Game.P2Pawn', checkpawn)
	{
		// End:0xEE
		if(__NFUN_130__(__NFUN_130__(__NFUN_151__(checkpawn.Health, 0), __NFUN_119__(checkpawn.Controller, none)), __NFUN_114__(P2Player(checkpawn.Controller), none)))
		{
			checkpawn.DestroyAllInventory();
			checkpawn.ResetGotDefaultInventory();
			checkpawn.AddDefaultInventory();
			// End:0xEE
			if(__NFUN_130__(TheGameState.bIsApocalypse, __NFUN_119__(PersonController(checkpawn.Controller), none)))
			{
				PersonController(checkpawn.Controller).ConvertToRiotMode();
			}
		}		
	}	
	return;
}
