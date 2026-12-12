Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.NukeWeapon.TurnOffHint'
function TurnOffHint()
{
	// End:0x30
	if(bShowMainHints)
	{
		bShowMainHints = false;
		HudHint1 = AltHint1;
		HudHint2 = AltHint2;
		UpdateHudHints();		
	}
	else
	{
		super(DualGrenadeWeapon).TurnOffHint();
	}
	return;
}
