Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAdmin.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0xE6
		case 2:
			// End:0xE3
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x5C
					case NextChoice:
						GetPlayerOwner().ConsoleCommand(__NFUN_168__("admin", "nextmap"));
						// End:0xE3
						break;
					// End:0x8D
					case RestartChoice:
						GetPlayerOwner().ConsoleCommand(__NFUN_168__("admin", "restartmap"));
						// End:0xE3
						break;
					// End:0xA3
					case GameMapChoice:
						GoToMenu(Class'Shell.MenuAdminGameType');
						// End:0xE3
						break;
					// End:0xB9
					case KickChoice:
						GoToMenu(Class'Shell.MenuAdminKickBan');
						// End:0xE3
						break;
					// End:0xCF
					case MessageChoice:
						GoToMenu(Class'Shell.MenuAdminMessage');
						// End:0xE3
						break;
					// End:0xE0
					case BackChoice:
						GoBack();
						// End:0xE3
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0xE9
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x0E3! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
