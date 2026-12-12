Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPlayer.SaveConfigs'
function SaveConfigs()
{
	local @NULL P;

	P = GetPlayerOwner();
	// End:0x43
	if(__NFUN_123__(InitName, NameBox.GetValue()))
	{
		P.ChangeName(NameBox.GetValue());
	}
	// End:0x89
	if(__NFUN_130__(__NFUN_119__(TeamCombo, none), __NFUN_123__(InitTeam, TeamCombo.GetValue2())))
	{
		P.ChangeTeam(int(TeamCombo.GetValue2()));
	}
	// End:0x105
	if(__NFUN_123__(InitClass, P.ConsoleCommand(__NFUN_168__("get", "Shell.MenuMulti MultiPlayerClass"))))
	{
		// End:0x105
		if(__NFUN_119__(MpPlayer(P), none))
		{
			MpPlayer(P).ChangeLoadOut(P.GetDefaultURL("Class"));
		}
	}
	super(UWindowWindow).SaveConfigs();
	P.__NFUN_536__();
	P.PlayerReplicationInfo.__NFUN_536__();
	return;
}
