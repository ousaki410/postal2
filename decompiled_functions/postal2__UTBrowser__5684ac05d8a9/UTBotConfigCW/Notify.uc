Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBotConfigCW.Notify'
function Notify()
{
	local @NULL C;

	// End:0x0D
	if(__NFUN_129__(Initialized))
	{
		return;
	}
	super(UBrowserPageWindow).Notify(C, E);
	switch(E)
	{
		// End:0x8B
		case 1:
			switch(C)
			{
				// End:0x41
				case MinPlayersEdit:
					MinPlayersChanged();
					// End:0x88
					break;
				// End:0x52
				case SkillCombo:
					SkillChanged();
					// End:0x88
					break;
				// End:0x63
				case AutoSkillCheck:
					AutoSkillChanged();
					// End:0x88
					break;
				// End:0x74
				case AutoFillCheck:
					AutoFillChanged();
					// End:0x88
					break;
				// End:0x85
				case BalanceCheck:
					BalanceChanged();
					// End:0x88
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x8E
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
