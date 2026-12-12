Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.DoNeckGurgle'
function DoNeckGurgle()
{
	local @NULL gb;

	// End:0x37
	if(__NFUN_130__(__NFUN_119__(GurgleClass, none), __NFUN_114__(FluidSpout, none)))
	{
		gb = __NFUN_278__(GurgleClass, self);
		AttachToBone(gb, 'MALE01 neck');
	}
	return;
}
