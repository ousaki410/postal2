Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageMain.Notify'
function Notify()
{
	local @NULL C;

	super(UBrowserPageWindow).Notify(C, E);
	switch(E)
	{
		// End:0x26E
		case 1:
			switch(C)
			{
				// End:0x63
				case BloodCheckbox:
					CheckboxChange("BaseFX.EffectMaker bSTPBloodFX", BloodCheckbox.GetValue());
					// End:0x26B
					break;
				// End:0xA9
				case FoodCheckbox:
					CheckboxChange("Postal2Game.xPatchManager bEatEffect", FoodCheckbox.GetValue());
					// End:0x26B
					break;
				// End:0xF2
				case CatnipCheckbox:
					CheckboxChange("Postal2Game.xPatchManager bCatnipEffect", CatnipCheckbox.GetValue());
					// End:0x26B
					break;
				// End:0x139
				case DualSFXCheckbox:
					CheckboxChange("Postal2Game.xPatchManager bDualEffect", DualSFXCheckbox.GetValue());
					// End:0x26B
					break;
				// End:0x180
				case RandomGunsCheckbox:
					CheckboxChange("Postal2Game.xPatchManager bRandomGuns", RandomGunsCheckbox.GetValue());
					// End:0x26B
					break;
				// End:0x1B8
				case MultiCheckbox:
					CheckboxChange("Shell.MenuMain bShowMP", MultiCheckbox.bChecked);
					// End:0x26B
					break;
				// End:0x204
				case MoveAchievementsCheckbox:
					CheckboxChange("Postal2Game.xPatchManager bMoveAchevements", MoveAchievementsCheckbox.bChecked);
					// End:0x26B
					break;
				// End:0x268
				case ClassicBackgroundCheckbox:
					// End:0x268
					if(bInitialized)
					{
						CheckboxChange("Postal2Game.xPatchManager bClassicBackground", ClassicBackgroundCheckbox.bChecked);
						GetGameSingle().ChangeMenuBackground();
					}
				// End:0xFFFF
				default:
					break;
			}
			// End:0x271
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
