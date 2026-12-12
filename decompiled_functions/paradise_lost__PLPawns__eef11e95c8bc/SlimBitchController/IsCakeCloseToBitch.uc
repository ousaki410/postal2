Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.IsCakeCloseToBitch'
function IsCakeCloseToBitch()
{
	local bool ReturnValue;

	// End:0x4B
	foreach __NFUN_313__(Class'PLPawns.SlimBitchCake', Cake)
	{
		// End:0x4A
		if(__NFUN_130__(__NFUN_119__(Cake, none), __NFUN_176__(__NFUN_225__(__NFUN_216__(Cake.Location, Pawn.Location)), DashSlashMinCakeDistance)))
		{			
			return true;
		}		
	}	
	return false;
	return;
}
