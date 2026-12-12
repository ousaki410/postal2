Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopStartGameCW.ResetPressed'
function ResetPressed()
{
	local @NULL Exclude;

	MutatorList = "";
	bKeepMutators = false;
	__NFUN_536__();
	WorkshopStartMatchCW(UTMenuStartMatchSC(StartTab.Page).ClientArea).GameCombo.SetSelectedIndex(0);
	WorkshopStartMatchCW(UTMenuStartMatchSC(StartTab.Page).ClientArea).EnhancedCheck.bChecked = false;
	WorkshopStartMatchCW(UTMenuStartMatchSC(StartTab.Page).ClientArea).DifficultyCombo.SetSelectedIndex(5);
	WorkshopMapListCW(WorkshopStartMatchCW(UTMenuStartMatchSC(StartTab.Page).ClientArea).MapWindow).Exclude.SetSelected(0.0000000, 0.0000000);
	WorkshopMutatorCW(MutatorTabPage.Page).KeepCheck.bChecked = false;
	Exclude = WorkshopMutatorCW(MutatorTabPage.Page).Exclude;
	Include = WorkshopMutatorCW(MutatorTabPage.Page).Include;
	J0x16C:

	// End:0x1B7 [Loop If]
	if(__NFUN_119__(Include.Items.Next, none))
	{
		Include.DoubleClickItem(UWindowListBoxItem(Include.Items.Next));
		// [Loop Continue]
		goto J0x16C;
	}
	return;
}
