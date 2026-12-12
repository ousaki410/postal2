Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopStartMatchCW.Notify'
function Notify()
{
	local @NULL C;

	super(UBrowserPageWindow).Notify(C, E);
	switch(E)
	{
		// End:0x104
		case 1:
			switch(C)
			{
				// End:0x34
				case GameCombo:
					GameChanged();
					// End:0x101
					break;
				// End:0x60
				case ClassicCheck:
					WorkshopStartGameCW(BotmatchParent).bClassic = ClassicCheck.bChecked;
				// End:0x8F
				case EnhancedCheck:
					WorkshopStartGameCW(BotmatchParent).bEnhanced = EnhancedCheck.bChecked;
					// End:0x101
					break;
				// End:0xBE
				case SkipCheck:
					WorkshopStartGameCW(BotmatchParent).bSkipIntro = SkipCheck.bChecked;
					// End:0x101
					break;
				// End:0xED
				case NoHolidaysCheckbox:
					WorkshopStartGameCW(BotmatchParent).bNoHolidays = NoHolidaysCheckbox.bChecked;
					// End:0x101
					break;
				// End:0xFE
				case DifficultyCombo:
					DiffChanged();
					// End:0x101
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x119
			break;
		// End:0x116
		case 2:
			switch(C)
			{
				// End:0xFFFF
				default:
					// End:0x119
					break;
					break;
			}
		// End:0xFFFF
		default:
			break;
	}
	return;
}
