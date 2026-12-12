Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.RemoveBot'
function RemoveBot()
{
	local @NULL B;

	// End:0x16
	if(__NFUN_119__(B.Squad, self))
	{
		return;
	}
	B.Squad = none;
	__NFUN_166__(Size);
	// End:0x63
	if(__NFUN_114__(SquadMembers, B))
	{
		SquadMembers = B.NextSquadMember;
		// End:0x60
		if(__NFUN_114__(SquadMembers, none))
		{
			__NFUN_279__();
			return;
		}		
	}
	else
	{
		Prev = SquadMembers;
		J0x6E:

		// End:0xC8 [Loop If]
		if(__NFUN_119__(Prev, none))
		{
			// End:0xB1
			if(__NFUN_114__(Prev.NextSquadMember, B))
			{
				Prev.NextSquadMember = B.NextSquadMember;
				// [Explicit Break]
				goto J0xC8;
			}
			Prev = Prev.NextSquadMember;
			// [Loop Continue]
			goto J0x6E;
		}
	}
	J0xC8:

	// End:0xDD
	if(__NFUN_114__(SquadLeader, B))
	{
		PickNewLeader();
	}
	return;
}
