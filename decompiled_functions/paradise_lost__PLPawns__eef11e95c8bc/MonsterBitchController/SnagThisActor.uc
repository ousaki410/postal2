Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.SnagThisActor'
function SnagThisActor()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0x50 [Loop If]
	if(__NFUN_150__(i, CaughtActors.Length))
	{
		// End:0x46
		if(__NFUN_114__(CaughtActors[i].Actor, Other))
		{
			CaughtActors[i].bLost = false;
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	// End:0x6D
	if(__NFUN_129__(__NFUN_548__(Other.Location, InhaleOrigin)))
	{
		return;
	}
	// End:0xB3
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(Pawn(Other), none), __NFUN_119__(Other.Class, Spit_Car_Class)), __NFUN_119__(Other.Class, Spit_Rock_Class)))
	{
		return;
	}
	// End:0xE3
	if(__NFUN_130__(__NFUN_114__(Other.Class, Spit_Rock_Class), Other.__NFUN_281__('ShrinkAndDie')))
	{
		return;
	}
	CaughtActors.Insert(0, 1);
	CaughtActors[0].Actor = Other;
	CaughtActors[0].CaughtTime = 0.0000000;
	CaughtActors[0].bLost = false;
	dlog(__NFUN_168__("Snagged actor:", string(Other)));
	// End:0x177
	if(__NFUN_114__(Pawn(Other), none))
	{
		Other.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		Other.__NFUN_3970__(0);
	}
	return;
}
