Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.DeathCrawlFromAttacker.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	// End:0x1C
	if(__NFUN_132__(__NFUN_114__(Other, none), __NFUN_178__(Damage, float(0))))
	{
		return;
	}
	// End:0x31
	if(__NFUN_154__(int(ScreamState), 0))
	{
		bDoCry = true;
	}
	// End:0x72
	if(bDoCry)
	{
		ScreamState = 1;
		SayTime = Say(MyPawn.myDialog.lCrying);
		__NFUN_280__(__NFUN_174__(SayTime, __NFUN_195__()), false);
	}
	return;
}
