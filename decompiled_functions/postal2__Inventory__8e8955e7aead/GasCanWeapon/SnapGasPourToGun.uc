Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.GasCanWeapon.SnapGasPourToGun'
function SnapGasPourToGun()
{
	local bool bInitArc;

	myrot = Instigator.GetViewRotation();
	__NFUN_161__(myrot.Pitch, FireRotator.Pitch);
	myrot.Pitch = __NFUN_156__(myrot.Pitch, 65535);
	__NFUN_161__(myrot.Yaw, FireRotator.Yaw);
	myrot.Yaw = __NFUN_156__(myrot.Yaw, 65535);
	__NFUN_161__(myrot.Roll, FireRotator.Roll);
	myrot.Roll = __NFUN_156__(myrot.Roll, 65535);
	__NFUN_229__(myrot, X, Y, Z);
	Forward = __NFUN_226__(Vector(myrot));
	StartPos = GetFireStart(X, Y, Z);
	gaspour.__NFUN_267__(StartPos);
	gaspour.SetDir(StartPos, Vector(myrot),, bInitArc);
	return;
}
