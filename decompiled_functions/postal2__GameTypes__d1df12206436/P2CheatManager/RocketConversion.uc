Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.RocketConversion'
function RocketConversion()
{
	local Class proj;

	proj.default.speed = __NFUN_171__(proj.default.speed, SpeedMod);
	proj.default.MaxSpeed = __NFUN_171__(proj.default.MaxSpeed, SpeedMod);
	proj.default.ForwardAccelerationMag = __NFUN_171__(proj.default.ForwardAccelerationMag, SpeedMod);
	// End:0xAA
	if(__NFUN_119__(Class<LauncherSeekingProjectileTrad>(proj), none))
	{
		Class<LauncherSeekingProjectileTrad>(proj).default.SeekingAccelerationMag = __NFUN_171__(Class<LauncherSeekingProjectileTrad>(proj).default.SeekingAccelerationMag, SpeedMod);
	}
	// End:0xE8
	if(__NFUN_119__(Class<LauncherSeekingProjectile>(proj), none))
	{
		Class<LauncherSeekingProjectile>(proj).default.SeekingAccelerationMag = __NFUN_171__(Class<LauncherSeekingProjectile>(proj).default.SeekingAccelerationMag, SpeedMod);
	}
	return;
}
