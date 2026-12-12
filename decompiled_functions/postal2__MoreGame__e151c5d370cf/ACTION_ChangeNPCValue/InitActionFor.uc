Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_ChangeNPCValue.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0xBC
	foreach C.__NFUN_304__(Class'FPSGame.FPSPawn', checkpawn, NPCTag)
	{
		// End:0xBB
		if(__NFUN_151__(checkpawn.Health, 0))
		{
			switch(ChangeValue)
			{
				// End:0x57
				case 0:
					checkpawn.bRiotMode = ChangeBoolean;
					// End:0xBB
					break;
				// End:0xB8
				case 1:
					// End:0x8A
					if(__NFUN_119__(AnimalPawn(checkpawn), none))
					{
						AnimalPawn(checkpawn).bGunCrazy = ChangeBoolean;						
					}
					else
					{
						// End:0xB5
						if(__NFUN_119__(P2Pawn(checkpawn), none))
						{
							P2Pawn(checkpawn).bGunCrazy = ChangeBoolean;
						}
					}
					// End:0xBB
					break;
				// End:0xFFFF
				default:
					break;
			}
		}
		else
		{			
		}/* !MISMATCHING REMOVE, tried ForEach got Type:Else Position:0x0BB! */		
		return false;
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:ForEach Position:0x000! */
}
