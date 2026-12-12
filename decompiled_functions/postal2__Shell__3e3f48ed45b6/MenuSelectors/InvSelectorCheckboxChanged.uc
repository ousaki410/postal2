Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuSelectors.InvSelectorCheckboxChanged'
function InvSelectorCheckboxChanged()
{
	// End:0xA1
	if(bUpdate)
	{
		// End:0x33
		if(InvSelectorCheckbox.GetValue())
		{
			DudePlayer(GetPlayerOwner()).AddInventorySelector();			
		}
		else
		{
			DudePlayer(GetPlayerOwner()).RemoveInventorySelector();
		}
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bUseInventorySelector"), string(InvSelectorCheckbox.GetValue())));
	}
	return;
}
