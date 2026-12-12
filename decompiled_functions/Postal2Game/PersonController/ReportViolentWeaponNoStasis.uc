Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ReportViolentWeaponNoStasis'
function ReportViolentWeaponNoStasis()
{
	local @NULL p2weap;

	HandleStasisChange();
	// End:0x5C
	if(__NFUN_129__(bStasis))
	{
		p2weap = P2Weapon(MyPawn.Weapon);
		// End:0x5C
		if(__NFUN_130__(__NFUN_119__(p2weap, none), __NFUN_151__(int(p2weap.ViolenceRank), 0)))
		{
			MyPawn.ReportPersonalLooksToOthers();
		}
	}
	return;
}
