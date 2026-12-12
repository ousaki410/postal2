Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.FinisherJump.BeginState'
function BeginState()
{
	local @NULL PostalDudeXYLoc;

	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = PostalDude;
	PostalDudeXYLoc = PostalDude.Location;
	PostalDudeXYLoc.Z = 0.0000000;
	SlimBitchXYLoc = SlimBitch.Location;
	SlimBitchXYLoc.Z = 0.0000000;
	FinisherJumpDir = __NFUN_226__(__NFUN_216__(SlimBitchXYLoc, PostalDudeXYLoc));
	FinisherJumpLoc = __NFUN_215__(FinisherEnd, __NFUN_212__(FinisherJumpDir, FinisherOffset));
	Pawn.__NFUN_3970__(4);
	InterpolateByDuration(FinisherBitchJumpTime, FinisherJumpLoc, 1);
	PlayAnimByDuration(FinisherJumpAnim, FinisherBitchJumpTime, AnimBlendTime);
	__NFUN_280__(FinisherBitchJumpTime, false);
	return;
}
