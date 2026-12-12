Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerTick'
function PlayerTick()
{
	local float DeltaTime;

	CheckPlayerValid();
	super(PlayerController).PlayerTick(DeltaTime);
	// End:0xB7
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		// End:0xB7
		if(__NFUN_130__(__NFUN_119__(MyMapScreen, none), __NFUN_119__(Pawn, none)))
		{
			// End:0x7C
			if(__NFUN_177__(__NFUN_225__(Pawn.Velocity), 0.0000000))
			{
				Yaw = Rotator(__NFUN_226__(Pawn.Velocity)).Yaw;				
			}
			else
			{
				Yaw = Pawn.Rotation.Yaw;
			}
			MyMapScreen.UpdateTrail(Pawn.Location, Yaw);
		}
	}
	// End:0x126
	if(__NFUN_130__(__NFUN_155__(int(bNextWeapon), 0), __NFUN_132__(__NFUN_130__(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastWeaponChange), 0.4000000), __NFUN_154__(RapidWeaponChange, 1)), __NFUN_130__(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastWeaponChange), 0.1000000), __NFUN_151__(RapidWeaponChange, 1)))))
	{
		NextWeapon();
	}
	// End:0x195
	if(__NFUN_130__(__NFUN_155__(int(bPrevWeapon), 0), __NFUN_132__(__NFUN_130__(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastWeaponChange), 0.4000000), __NFUN_154__(RapidWeaponChange, 1)), __NFUN_130__(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastWeaponChange), 0.1000000), __NFUN_151__(RapidWeaponChange, 1)))))
	{
		PrevWeapon();
	}
	// End:0x1B8
	if(__NFUN_130__(__NFUN_154__(int(bNextWeapon), 0), __NFUN_154__(int(bPrevWeapon), 0)))
	{
		RapidWeaponChange = 0;
	}
	return;
}
