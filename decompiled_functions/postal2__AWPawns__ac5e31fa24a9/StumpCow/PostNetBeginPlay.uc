Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.StumpCow.PostNetBeginPlay'
simulated function PostNetBeginPlay()
{
	super(Actor).PostNetBeginPlay();
	// End:0x68
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		// End:0x65
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(AWCowPawn(Base), none), __NFUN_129__(Base.bDeleteMe)), __NFUN_255__(AttachmentBone, 'None')))
		{
			AWCowPawn(Base).ClientSetupStump(self);			
		}
		else
		{
			__NFUN_279__();
		}
	}
	return;
}
