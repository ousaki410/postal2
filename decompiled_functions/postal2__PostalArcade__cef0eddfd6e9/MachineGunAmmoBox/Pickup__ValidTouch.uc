Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.MachineGunAmmoBox.Pickup.ValidTouch'
function ValidTouch()
{
	local @NULL Other;

	// End:0x35
	if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(PlayerController(Pawn(Other).Controller), none)))
	{
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
