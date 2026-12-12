Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.P2DebugMenu_Main.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0xC4
		case 2:
			// End:0xC1
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x56
					case StartGameAW7:
						LaunchMapSelect("GameTypes.AWPGameInfo");
						// End:0xC1
						break;
					// End:0x83
					case StartGameMF:
						LaunchMapSelect("GameTypes.GameSinglePlayer");
						// End:0xC1
						break;
					// End:0xAD
					case StartGameWeekend:
						LaunchMapSelect("GameTypes.AWGameSPFinal");
						// End:0xC1
						break;
					// End:0xBE
					case BackChoice:
						GoBack();
						// End:0xC1
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0xC7
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x0C1! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
