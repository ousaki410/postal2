Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAchievementList.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0xD1
		case 2:
			// End:0xCE
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x69
					case NextChoice:
						// End:0x5B
						if(__NFUN_150__(__NFUN_146__(AchIndex, ACH_MAX), AchIndexMax))
						{
							__NFUN_161__(AchIndex, ACH_MAX);
							__NFUN_536__();
						}
						GoToMenu(Class'Shell.MenuAchievementList');
						// End:0xCE
						break;
					// End:0xBA
					case PrevChoice:
						// End:0x85
						if(__NFUN_152__(AchIndex, 0))
						{
							GoBack();							
						}
						else
						{
							AchIndex = __NFUN_147__(AchIndex, ACH_MAX);
							// End:0xA9
							if(__NFUN_152__(AchIndex, 0))
							{
								AchIndex = 0;
							}
							__NFUN_536__();
							GoToMenu(Class'Shell.MenuAchievementList');
						}
						// End:0xCE
						break;
					// End:0xCB
					case BackChoice:
						GoBack();
						// End:0xCE
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0xD4
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x0CE! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
