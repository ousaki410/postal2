Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mover.PostBeginPlay'
function PostBeginPlay()
{
	local @NULL M;

	// End:0x51
	if(__NFUN_129__(bSlave))
	{
		// End:0x50
		foreach __NFUN_313__(Class'Engine.Mover', M, Tag)
		{
			// End:0x4F
			if(M.bSlave)
			{
				M.__NFUN_113__('None');
				M.__NFUN_298__(self);
			}			
		}		
	}
	// End:0xC9
	if(__NFUN_114__(Leader, none))
	{
		Leader = self;
		// End:0xC8
		foreach __NFUN_313__(Class'Engine.Mover', M)
		{
			// End:0xC7
			if(__NFUN_130__(__NFUN_119__(M, self), __NFUN_254__(M.ReturnGroup, ReturnGroup)))
			{
				M.Leader = self;
				M.Follower = Follower;
				Follower = M;
			}			
		}		
	}
	return;
}
