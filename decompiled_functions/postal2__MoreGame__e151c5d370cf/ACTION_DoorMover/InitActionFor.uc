Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_DoorMover.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x178
	foreach C.__NFUN_313__(Class'Postal2Game.DoorMover', D, DoorTag)
	{
		// End:0x3F
		if(__NFUN_154__(int(NewLockedFront), int(1)))
		{
			D.LockedFront = false;
		}
		// End:0x60
		if(__NFUN_154__(int(NewLockedFront), int(2)))
		{
			D.LockedFront = true;
		}
		// End:0x91
		if(__NFUN_154__(int(NewLockedFront), int(3)))
		{
			D.LockedFront = __NFUN_129__(D.LockedFront);
		}
		// End:0xB2
		if(__NFUN_154__(int(NewLockedBack), int(1)))
		{
			D.LockedBack = false;
		}
		// End:0xD3
		if(__NFUN_154__(int(NewLockedBack), int(2)))
		{
			D.LockedBack = true;
		}
		// End:0x104
		if(__NFUN_154__(int(NewLockedBack), int(3)))
		{
			D.LockedBack = __NFUN_129__(D.LockedFront);
		}
		// End:0x125
		if(__NFUN_154__(int(NewStaysLocked), int(1)))
		{
			D.StaysLocked = false;
		}
		// End:0x146
		if(__NFUN_154__(int(NewStaysLocked), int(2)))
		{
			D.StaysLocked = true;
		}
		// End:0x177
		if(__NFUN_154__(int(NewStaysLocked), int(3)))
		{
			D.StaysLocked = __NFUN_129__(D.LockedFront);
		}		
	}	
	return false;
	return;
}
