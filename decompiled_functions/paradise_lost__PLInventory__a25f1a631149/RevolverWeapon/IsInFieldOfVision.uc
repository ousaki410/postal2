Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.RevolverWeapon.IsInFieldOfVision'
function IsInFieldOfVision()
{
	local @NULL Other;

	// End:0x28
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_114__(PlayerController(Instigator.Controller), none)))
	{
		return false;
	}
	TargetDir = __NFUN_226__(__NFUN_216__(GetHeadLocation(Other), Instigator.Location));
	MinAngle = __NFUN_172__(PlayerController(Instigator.Controller).FovAngle, 180.0000000);
	return __NFUN_179__(__NFUN_219__(TargetDir, Vector(Rotation)), MinAngle);
	return;
}
