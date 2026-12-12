Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.DLCMainCW.Notify'
function Notify()
{
	local @NULL C;

	switch(E)
	{
		// End:0x4C
		case 2:
			switch(C)
			{
				// End:0x37
				case BuyButton:
					// End:0x35
					if(__NFUN_129__(BuyButton.bDisabled))
					{
						StartPressed();
					}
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
