Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.InitRagdollSkels'
simulated function InitRagdollSkels()
{
	local int Max;

	// End:0x19
	if(__NFUN_151__(RagdollSkels.Length, 0))
	{
		RagdollSkels.Remove(0, RagdollSkels.Length);
	}
	// End:0x32
	if(__NFUN_151__(RagdollPawns.Length, 0))
	{
		RagdollPawns.Remove(0, RagdollPawns.Length);
	}
	RagdollSkels.Insert(0, Max);
	RagdollPawns.Insert(0, Max);
	i = 0;
	J0x51:

	// End:0x106 [Loop If]
	if(__NFUN_150__(i, RagdollSkels.Length))
	{
		RagdollSkels[i] = new (none) Class'Engine.KarmaParamsSkel';
		// End:0xC8
		if(__NFUN_114__(RagdollSkels[i], none))
		{
			__NFUN_232__(__NFUN_112__(string(self), " ERROR::InitRagdollSkels, KarmaParamsSkel not allocated!"));
		}
		RagdollSkels[i].KFriction = 0.8000000;
		RagdollSkels[i].KImpactThreshold = 500.0000000;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x51;
	}
	return;
}
