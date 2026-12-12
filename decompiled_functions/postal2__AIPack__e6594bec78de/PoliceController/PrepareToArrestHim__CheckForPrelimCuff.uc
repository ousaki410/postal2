Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.PrepareToArrestHim.CheckForPrelimCuff'
function CheckForPrelimCuff()
{
	local bool ReturnValue;

	Dir = __NFUN_216__(MyPawn.Location, Attacker.Location);
	// End:0xDD
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_129__(Attacker.ViolentWeaponNotEquipped()), Attacker.HasPantsDown()), __NFUN_129__(CanSeePawn(MyPawn, Attacker))), __NFUN_177__(__NFUN_225__(Dir), float(400))), Attacker.Controller.__NFUN_281__('PlayerSuicideByGrenade')), __NFUN_130__(__NFUN_119__(P2Player(Attacker.Controller), none), __NFUN_155__(int(P2Player(Attacker.Controller).RadarTargetState), int(0)))))
	{
		return false;
	}
	return true;
	return;
}
