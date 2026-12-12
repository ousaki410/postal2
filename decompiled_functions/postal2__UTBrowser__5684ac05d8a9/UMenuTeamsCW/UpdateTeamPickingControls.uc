Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuTeamsCW.UpdateTeamPickingControls'
function UpdateTeamPickingControls()
{
	// End:0x117
	if(__NFUN_119__(T1Label, none))
	{
		// End:0x9F
		if(__NFUN_114__(TeamRadioGroup.GetSelectedButton(), PickTeamsRadio))
		{
			T1Label.ShowWindow();
			T1Combo.ShowWindow();
			T1Banner.ShowWindow();
			T1Description.ShowWindow();
			T2Label.ShowWindow();
			T2Combo.ShowWindow();
			T2Banner.ShowWindow();
			T2Description.ShowWindow();			
		}
		else
		{
			T1Label.HideWindow();
			T1Combo.HideWindow();
			T1Banner.HideWindow();
			T1Description.HideWindow();
			T2Label.HideWindow();
			T2Combo.HideWindow();
			T2Banner.HideWindow();
			T2Description.HideWindow();
		}
	}
	return;
}
