Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Limb.SnapToCat'
function SnapToCat()
{
	local @NULL Other;

	__NFUN_113__('GrabbedByPawn');
	Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
	Velocity = vect(0.0000000, 0.0000000, 0.0000000);
	__NFUN_3970__(0);
	__NFUN_262__(false, false, false);
	bCollideWorld = false;
	Other.AttachToBone(self, BName);
	setrot.Yaw = 16000;
	SetRelativeRotation(setrot);
	setloc.Y = -20.0000000;
	SetRelativeLocation(setloc);
	return;
}
