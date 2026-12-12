Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuRosterCW.UpdateRoster'
function UpdateRoster()
{
	local Class TeamClass;

	// End:0x67
	if(__NFUN_114__(RosterRadioGroup.GetSelectedButton(), PickRosterRadio))
	{
		Class<DeathMatch>(BotmatchParent.GameClass).default.bUsePickedRoster = true;
		Class<DeathMatch>(BotmatchParent.GameClass).default.PickedRoster = RosterCombo.GetValue2();		
	}
	else
	{
		Class<DeathMatch>(BotmatchParent.GameClass).default.bUsePickedRoster = false;
	}
	RosterDescription.Clear();
	TeamClass = Class<MpTeamInfo>(DynamicLoadObject(RosterCombo.GetValue2(), Class'Core.Class'));
	// End:0x13E
	if(__NFUN_119__(TeamClass, none))
	{
		// End:0xF9
		if(__NFUN_119__(TeamClass.default.TeamTextureNoMips, none))
		{
			RosterBanner.SetBanner(TeamClass.default.TeamTextureNoMips);			
		}
		else
		{
			RosterBanner.SetBanner(none);
		}
		// End:0x13B
		if(__NFUN_123__(TeamClass.default.TeamDescription, ""))
		{
			RosterDescription.AddText(TeamClass.default.TeamDescription);
		}		
	}
	else
	{
		RosterBanner.SetBanner(none);
	}
	return;
}
