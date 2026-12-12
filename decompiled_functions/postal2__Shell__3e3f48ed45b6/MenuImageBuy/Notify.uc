Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuImageBuy.Notify'
function Notify()
{
	local @NULL C;

	super(ShellMenuCW).Notify(C, E);
	switch(E)
	{
		// End:0x9B
		case 2:
			switch(C)
			{
				// End:0x4A
				case BuyChoice:
					GetPlayerOwner().ConsoleCommand(__NFUN_168__("start", strBuyLink));
				// End:0x95
				case ExitChoice:
					// End:0x7E
					if(__NFUN_155__(SongHandle, 0))
					{
						GetGameSingle().StopMusicExt(SongHandle, 0.1000000);
						SongHandle = 0;
					}
					ShellRootWindow(Root).ExitApp();
					// End:0x98
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x9E
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
