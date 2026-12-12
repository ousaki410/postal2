Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawWeapon.PickAltFireAnim'
function PickAltFireAnim()
{
	local name ReturnValue;

	i = __NFUN_167__(2);
	switch(i)
	{
		// End:0x1B
		case 0:
			return 'Shoot1Left';
		// End:0x25
		case 1:
			return 'Shoot1Right';
		// End:0xFFFF
		default:
			return;
			break;
	}
}
