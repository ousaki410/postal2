Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2DualWieldWeapon.SetupWeaponGlow'
function SetupWeaponGlow()
{
	local byte FlashGlow;

	// End:0xE1
	if(bDualWielding)
	{
		// End:0xE1
		if(__NFUN_119__(LeftWeapon, none))
		{
			// End:0x98
			if(__NFUN_154__(int(FlashGlow), 0))
			{
				// End:0x81
				if(P2GameInfoSingle(Level.Game).xManager.bOverwriteWeaponProperties)
				{
					LeftWeapon.AmbientGlow = P2GameInfoSingle(Level.Game).xManager.iWeaponBrightness;					
				}
				else
				{
					LeftWeapon.AmbientGlow = default.AmbientGlow;
				}				
			}
			else
			{
				FinalGlow = __NFUN_146__(int(LeftWeapon.AmbientGlow), int(FlashGlow));
				// End:0xCB
				if(__NFUN_151__(FinalGlow, 250))
				{
					FinalGlow = 250;
				}
				LeftWeapon.AmbientGlow = byte(FinalGlow);
			}
		}
	}
	super.SetupWeaponGlow(FlashGlow);
	return;
}
