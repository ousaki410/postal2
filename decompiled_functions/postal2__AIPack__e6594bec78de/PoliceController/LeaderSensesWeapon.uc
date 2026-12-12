Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.LeaderSensesWeapon'
function LeaderSensesWeapon()
{
	local bool ReturnValue;

	PlayerHintDropWeapon(Attacker, true);
	// End:0x22
	if(__NFUN_129__(MyPawn.bTeamLeader))
	{
		return false;
	}
	p2p = P2Player(Attacker.Controller);
	// End:0x5E
	if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_114__(p2p.LastWeaponSeen, none)))
	{
		return false;
	}
	return true;
	return;
}
