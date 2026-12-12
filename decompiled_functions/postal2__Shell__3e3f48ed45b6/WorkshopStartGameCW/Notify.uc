Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopStartGameCW.Notify'
function Notify()
{
	local @NULL C;

	switch(E)
	{
		// End:0x48
		case 2:
			switch(C)
			{
				// End:0x23
				case StartButton:
					StartPressed();
					return;
				// End:0x33
				case ResetButton:
					ResetPressed();
					return;
				// End:0xFFFF
				default:
					super(UMenuBotmatchClientWindow).Notify(C, E);
					return;
					break;
			}
		// End:0xFFFF
		default:
			super(UMenuBotmatchClientWindow).Notify(C, E);
			return;
			break;
	}
	return;
}
