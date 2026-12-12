Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.FaceToTalkTrigger.WaitForFacing.Tick'
function Tick()
{
	local float DeltaTime;

	// End:0x5F
	if(__NFUN_119__(TriggerActor, none))
	{
		// End:0x5F
		if(__NFUN_130__(__NFUN_177__(__NFUN_219__(__NFUN_226__(__NFUN_216__(Location, TriggerActor.Location)), Vector(TriggerActor.Rotation)), CanSeeViewCone), __NFUN_548__(Location, TriggerActor.Location)))
		{
			SaySomething();
		}
	}
	return;
}
