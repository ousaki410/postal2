Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.BaseballBatWeapon.SendSwingAlert'
function SendSwingAlert()
{
	local float UseRadius;

	// End:0x3B
	if(__NFUN_119__(Owner, none))
	{
		endpt = __NFUN_215__(Owner.Location, __NFUN_213__(UseMeleeDist, Vector(Owner.Rotation)));		
	}
	else
	{
		endpt = Location;
	}
	// End:0xB1
	foreach __NFUN_312__(Class'Postal2Game.P2MoCapPawn', Victims, UseRadius, endpt)
	{
		// End:0xB0
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Victims, none), __NFUN_129__(Victims.bDeleteMe)), __NFUN_151__(Victims.Health, 0)))
		{
			Victims.BigWeaponAlert(P2MoCapPawn(Owner));
		}		
	}	
	return;
}
