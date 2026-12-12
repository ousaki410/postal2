Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ConcernedAboutWeapon'
function ConcernedAboutWeapon()
{
	local @NULL checkweap;

	// End:0x56
	if(__NFUN_132__(__NFUN_151__(int(checkweap.ViolenceRank), int(MyPawn.ViolenceRankTolerance)), __NFUN_130__(__NFUN_151__(int(checkweap.ViolenceRank), 0), checkweap.IsFiring())))
	{
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
