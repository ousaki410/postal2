Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CowHeadProjectile.MakeAnthCloud'
function MakeAnthCloud()
{
	local @NULL HitNormal;

	// End:0x4E
	if(__NFUN_119__(MyCloud, none))
	{
		// End:0x27
		if(MyCloud.bDeleteMe)
		{
			MyCloud = none;			
		}
		else
		{
			// End:0x4E
			if(__NFUN_177__(__NFUN_225__(__NFUN_216__(Location, MyCloud.Location)), float(200)))
			{
				MyCloud = none;
			}
		}
	}
	// End:0x8B
	if(__NFUN_114__(MyCloud, none))
	{
		MyCloud = __NFUN_278__(Class'FX.AnthCloud', Owner,, __NFUN_215__(Location, __NFUN_213__(Class'FX.AnthPuff'.default.CollisionHeight, HitNormal)));
		return true;
	}
	return false;
	return;
}
