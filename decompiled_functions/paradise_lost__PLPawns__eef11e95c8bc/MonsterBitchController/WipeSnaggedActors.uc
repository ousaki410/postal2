Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.WipeSnaggedActors'
function WipeSnaggedActors()
{
	local int i;

	i = 0;
	J0x07:

	// End:0xB7 [Loop If]
	if(__NFUN_150__(i, CaughtActors.Length))
	{
		// End:0xAD
		if(__NFUN_130__(__NFUN_119__(CaughtActors[i].Actor, none), __NFUN_114__(Pawn(CaughtActors[i].Actor), none)))
		{
			CaughtActors[i].Actor.__NFUN_3970__(2);
			__NFUN_182__(CaughtActors[i].Actor.Velocity.X, 0.1000000);
			__NFUN_182__(CaughtActors[i].Actor.Velocity.Y, 0.1000000);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	CaughtActors.Length = 0;
	dlog("Wiped snagged actors");
	return;
}
