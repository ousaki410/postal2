Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitch.Destroyed'
event Destroyed()
{
	local int i;

	// End:0x1E
	if(__NFUN_119__(earlycheck, none))
	{
		earlycheck.__NFUN_279__();
		earlycheck = none;
	}
	i = 0;
	J0x25:

	// End:0x7E [Loop If]
	if(__NFUN_150__(i, CollisionParts.Length))
	{
		// End:0x74
		if(__NFUN_119__(CollisionParts[i].part, none))
		{
			CollisionParts[i].part.__NFUN_279__();
			CollisionParts[i].part = none;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x25;
	}
	// End:0x9C
	if(__NFUN_119__(GreatEye, none))
	{
		GreatEye.__NFUN_279__();
		GreatEye = none;
	}
	super(AWPerson).Destroyed();
	return;
}
