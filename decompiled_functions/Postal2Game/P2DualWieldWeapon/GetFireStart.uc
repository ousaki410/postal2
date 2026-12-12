Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2DualWieldWeapon.GetFireStart'
simulated function GetFireStart()
{
	local @NULL X;

	// End:0x69
	if(__NFUN_119__(RightWeapon, none))
	{
		return __NFUN_215__(__NFUN_215__(__NFUN_215__(__NFUN_215__(Instigator.Location, Instigator.EyePosition()), __NFUN_213__(FireOffset.X, X)), __NFUN_213__(__NFUN_169__(FireOffset.Y), Y)), __NFUN_213__(FireOffset.Z, Z));		
	}
	else
	{
		return __NFUN_215__(__NFUN_215__(__NFUN_215__(__NFUN_215__(Instigator.Location, Instigator.EyePosition()), __NFUN_213__(FireOffset.X, X)), __NFUN_213__(FireOffset.Y, Y)), __NFUN_213__(FireOffset.Z, Z));
	}
	return;
}
