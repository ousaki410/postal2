Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioWeapon.MakeCommand'
function MakeCommand()
{
	local @NULL HitLocation;

	StartTrace = Location;
	EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(Vector(Rotation), 16384.0000000));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	// End:0x60
	if(__NFUN_119__(Other, none))
	{
		__NFUN_184__(HitLocation.Z, 72.0000000);
	}
	// End:0x89
	if(__NFUN_119__(PartnerController, none))
	{
		PartnerController.ReceiveCommand(CurrentCommand, Other, HitLocation);
	}
	// End:0xBA
	if(__NFUN_130__(__NFUN_155__(int(CurrentCommand), int(3)), __NFUN_155__(int(CurrentCommand), int(4))))
	{
		CommandMenuIndex = 0;
		CurrentCommand = 0;
	}
	return;
}
