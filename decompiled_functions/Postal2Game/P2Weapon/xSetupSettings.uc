Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.xSetupSettings'
simulated function xSetupSettings()
{
	local bool bRestoreDefaults;

	xManager = P2GameInfoSingle(Level.Game).xManager;
	// End:0x2F
	if(__NFUN_114__(xManager, none))
	{
		return;
	}
	SetupAltMuzzleFlash(int(xManager.iMFEffect));
	// End:0x1A2
	if(xManager.bOverwriteWeaponProperties)
	{
		fCheck = xManager.fWeaponBob;
		// End:0x85
		if(__NFUN_181__(fCheck, BobDamping))
		{
			BobDamping = fCheck;
		}
		fCheck = float(xManager.iWeaponBrightness);
		// End:0xB9
		if(__NFUN_181__(fCheck, float(AmbientGlow)))
		{
			AmbientGlow = byte(fCheck);
		}
		fCheck = xManager.fWeaponFOV;
		// End:0xEF
		if(__NFUN_181__(fCheck, xDisplayFOV))
		{
			xDisplayFOV = fCheck;
			xDoDispOverw = true;
		}
		fCheck = xManager.fWeaponXoffset;
		// End:0x125
		if(__NFUN_181__(fCheck, xOffsetX))
		{
			xOffsetX = fCheck;
			xDoDispOverw = true;
		}
		fCheck = xManager.fWeaponYoffset;
		// End:0x15B
		if(__NFUN_181__(fCheck, xOffsetY))
		{
			xOffsetY = fCheck;
			xDoDispOverw = true;
		}
		fCheck = xManager.fWeaponZoffset;
		// End:0x191
		if(__NFUN_181__(fCheck, xOffsetZ))
		{
			xOffsetZ = fCheck;
			xDoDispOverw = true;
		}
		// End:0x1A2
		if(xDoDispOverw)
		{
			xDisplayOverwrite = true;
		}
	}
	// End:0x1ED
	if(bRestoreDefaults)
	{
		BobDamping = default.BobDamping;
		AmbientGlow = default.AmbientGlow;
		xDisplayFOV = 0.0000000;
		xOffsetX = 0.0000000;
		xOffsetY = 0.0000000;
		xOffsetZ = 0.0000000;
	}
	return;
}
