Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:229 Names Offset:64 Exports Count:111 Exports Offset:21970 Imports Count:92 Imports Offset:21161
GUID:D0390EC149925878BD90B2ADAE8E6858
Generations Count:1
Performing command: 'obj decompile RevSkr01.WormsControl.Testterrain'
function Testterrain()
{
	local @NULL P;

	// End:0x6D
	if(__NFUN_154__(int(P.Physics), int(11)))
	{
		Tr = __NFUN_277__(HitLocation, HitNormal, __NFUN_216__(P.Location, vect(0.0000000, 0.0000000, 100.0000000)), P.Location, false);
		// End:0x6A
		if(__NFUN_119__(TerrainInfo(Tr), none))
		{
			return true;
		}		
	}
	else
	{
		Tr = __NFUN_277__(HitLocation, HitNormal, __NFUN_216__(P.Location, vect(0.0000000, 0.0000000, 110.0000000)), P.Location, true);
		// End:0xBE
		if(__NFUN_119__(TerrainInfo(Tr), none))
		{
			return true;
		}
	}
	return;
}
