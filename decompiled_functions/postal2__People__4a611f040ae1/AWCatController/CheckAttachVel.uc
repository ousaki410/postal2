Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.CheckAttachVel'
function CheckAttachVel()
{
	local float velx;

	// End:0x37
	if(__NFUN_177__(pos, Top))
	{
		// End:0x29
		if(__NFUN_177__(velx, float(0)))
		{
			velx = __NFUN_169__(velx);
		}
		pos = Top;		
	}
	else
	{
		// End:0x6B
		if(__NFUN_176__(pos, Bot))
		{
			// End:0x60
			if(__NFUN_176__(velx, float(0)))
			{
				velx = __NFUN_169__(velx);
			}
			pos = Bot;
		}
	}
	return;
}
