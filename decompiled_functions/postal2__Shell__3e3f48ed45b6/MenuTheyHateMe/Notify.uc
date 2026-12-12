Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuTheyHateMe.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0xA0
		case 2:
			switch(C)
			{
				// End:0x89
				case BackChoice:
					// End:0x80
					if(__NFUN_119__(MyMenuStart, none))
					{
						GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficultyNumber"), "0"));
					}
					GoBack();
					// End:0x9D
					break;
				// End:0x9A
				case StartChoice:
					GoBack();
					// End:0x9D
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xA3
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
