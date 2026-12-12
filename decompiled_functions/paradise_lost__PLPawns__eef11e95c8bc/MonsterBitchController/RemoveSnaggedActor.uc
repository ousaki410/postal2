Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.RemoveSnaggedActor'
function RemoveSnaggedActor()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0xC2 [Loop If]
	if(__NFUN_150__(i, CaughtActors.Length))
	{
		// End:0xB8
		if(__NFUN_114__(CaughtActors[i].Actor, Other))
		{
			CaughtActors.Remove(i, 1);
			dlog(__NFUN_168__("Removed snagged actor:", string(Other)));
			// End:0xB6
			if(__NFUN_114__(Pawn(Other), none))
			{
				Other.__NFUN_3970__(2);
				__NFUN_182__(Other.Velocity.X, 0.1000000);
				__NFUN_182__(Other.Velocity.Y, 0.1000000);
			}
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
