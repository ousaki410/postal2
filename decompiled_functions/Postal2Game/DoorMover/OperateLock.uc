Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorMover.OperateLock'
function OperateLock()
{
	local float thedot;

	// End:0x0D
	if(__NFUN_129__(AllowOpenTry))
	{
		return false;
	}
	// End:0x60
	if(__NFUN_177__(thedot, float(0)))
	{
		LockedThisSide = byte(LockedFront);
		ret = TryDoorThisSide(LockedBack, LockedThisSide, true, Other);
		// End:0x5D
		if(LockedFront)
		{
			LockedFront = bool(LockedThisSide);
		}		
	}
	else
	{
		LockedThisSide = byte(LockedBack);
		ret = TryDoorThisSide(LockedFront, LockedThisSide, false, Other);
		// End:0xA3
		if(LockedBack)
		{
			LockedBack = bool(LockedThisSide);
		}
	}
	// End:0xE7
	if(__NFUN_119__(DoorPathNode, none))
	{
		// End:0xD6
		if(__NFUN_132__(LockedFront, LockedBack))
		{
			DoorPathNode.bBlocked = true;			
		}
		else
		{
			DoorPathNode.bBlocked = false;
		}
	}
	return ret;
	return;
}
