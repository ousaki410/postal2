Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Stump.PostNetBeginPlay'
simulated function PostNetBeginPlay()
{
	super(Actor).PostNetBeginPlay();
	// End:0x73
	if(__NFUN_130__(__NFUN_150__(int(Role), int(ROLE_Authority)), bClientSync))
	{
		// End:0x70
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(AWPerson(Base), none), __NFUN_129__(Base.bDeleteMe)), __NFUN_255__(AttachmentBone, 'None')))
		{
			AWPerson(Base).ClientSetupStump(self);			
		}
		else
		{
			__NFUN_279__();
		}
	}
	return;
}
