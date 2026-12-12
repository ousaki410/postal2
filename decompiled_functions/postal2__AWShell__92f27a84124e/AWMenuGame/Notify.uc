Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:199 Names Offset:64 Exports Count:99 Exports Offset:33560 Imports Count:119 Imports Offset:32509
GUID:4394FC554D8C14F3A23AEFAD525EF44F
Generations Count:1
Performing command: 'obj decompile AWShell.AWMenuGame.Notify'
function Notify()
{
	local @NULL C;

	super(ShellMenuCW).Notify(C, E);
	switch(E)
	{
		// End:0xA8
		case 2:
			switch(C)
			{
				// End:0x34
				case ResumeChoice:
					ResumeGame();
					// End:0xA5
					break;
				// End:0x4A
				case CheatsChoice:
					GoToMenu(MenuCheatsClass);
					// End:0xA5
					break;
				// End:0x60
				case SaveChoice:
					GoToMenu(MenuSaveClass);
					// End:0xA5
					break;
				// End:0x76
				case LoadChoice:
					GoToMenu(MenuLoadClass);
					// End:0xA5
					break;
				// End:0x8C
				case QuitChoice:
					GoToMenu(MenuQuitClass);
					// End:0xA5
					break;
				// End:0xA2
				case OptionsChoice:
					GoToMenu(MenuOptionsClass);
					// End:0xA5
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xAB
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
