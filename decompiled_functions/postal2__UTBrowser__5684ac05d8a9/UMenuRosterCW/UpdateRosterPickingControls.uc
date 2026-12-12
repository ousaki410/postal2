Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuRosterCW.UpdateRosterPickingControls'
function UpdateRosterPickingControls()
{
	// End:0x9F
	if(__NFUN_119__(RosterLabel, none))
	{
		// End:0x63
		if(__NFUN_114__(RosterRadioGroup.GetSelectedButton(), PickRosterRadio))
		{
			RosterLabel.ShowWindow();
			RosterCombo.ShowWindow();
			RosterBanner.ShowWindow();
			RosterDescription.ShowWindow();			
		}
		else
		{
			RosterLabel.HideWindow();
			RosterCombo.HideWindow();
			RosterBanner.HideWindow();
			RosterDescription.HideWindow();
		}
	}
	return;
}
