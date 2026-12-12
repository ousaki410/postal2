Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAdminKickBan.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0xCC
		case 2:
			// End:0xC9
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x70
					case KickChoice:
						GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("admin", "kick"), PlayerCombo.GetValue()));
						HideMenu();
						// End:0xC9
						break;
					// End:0xB5
					case BanChoice:
						GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("admin", "kickban"), PlayerCombo.GetValue()));
						HideMenu();
						// End:0xC9
						break;
					// End:0xC6
					case BackChoice:
						GoBack();
						// End:0xC9
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0xCF
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x0C9! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
