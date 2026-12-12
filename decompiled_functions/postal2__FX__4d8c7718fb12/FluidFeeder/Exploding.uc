Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidFeeder.Exploding'
function Exploding()
{
	local @NULL StartPos;

	// End:0x1F
	if(__NFUN_119__(Instigator, none))
	{
		StartPos = Instigator.Location;
	}
	__NFUN_278__(Class'FX.FireWoof',,, StartPos);
	HurtRadius(1.0000000, 500.0000000, Class'BaseFX.BurnedDamage', 50000.0000000, StartPos);
	SeverLinks(0.0000000, false);
	__NFUN_279__();
	return;
}
