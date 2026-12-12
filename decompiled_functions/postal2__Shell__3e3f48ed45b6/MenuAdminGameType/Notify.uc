Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAdminGameType.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	// End:0x1D
	if(__NFUN_129__(bInitialized))
	{
		return;
	}
	switch(E)
	{
		// End:0x69
		case 1:
			// End:0x69
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x5B
					case GameTypeCombo:
						LoadMaps(GameTypeCombo.GetValue2());
						// End:0x69
						break;
					// End:0x66
					case MapCombo:
						// End:0x69
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
		// End:0xF0
		case 2:
			// End:0xED
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0xD9
					case ApplyChoice:
						GetPlayerOwner().ConsoleCommand(__NFUN_112__(__NFUN_112__(__NFUN_168__(__NFUN_168__("admin", "switch"), MapCombo.GetValue2()), "?Game="), GameTypeCombo.GetValue2()));
						// End:0xED
						break;
					// End:0xEA
					case BackChoice:
						GoBack();
						// End:0xED
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0xF3
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x0ED! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x069! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x01D! */
}
