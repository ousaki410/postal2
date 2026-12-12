Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.CashierDialogController.SayDialogLine'
function SayDialogLine()
{
	local @NULL DialogLine;

	// End:0x31
	if(__NFUN_132__(__NFUN_132__(__NFUN_154__(DialogLine.Sounds.Length, 0), __NFUN_114__(MyPawn, none)), __NFUN_114__(CustomerPawn, none)))
	{
		return 0.1000000;
	}
	Line = GetRandomSound(DialogLine.Sounds);
	// End:0x58
	if(__NFUN_114__(Line, none))
	{
		return 0.1000000;
	}
	SayTime = GetSoundDuration(Line);
	// End:0x94
	if(__NFUN_178__(SayTime, 1.0000000))
	{
		AnimRate = __NFUN_174__(1.0000000, __NFUN_175__(1.0000000, SayTime));		
	}
	else
	{
		// End:0xC5
		if(__NFUN_176__(SayTime, 10.0000000))
		{
			AnimRate = __NFUN_175__(1.0000000, __NFUN_172__(SayTime, __NFUN_171__(float(2), 10.0000000)));			
		}
		else
		{
			AnimRate = 0.5000000;
		}
	}
	GestureAnim = GetRandomAnim(DialogLine.GestureAnims);
	// End:0x121
	if(__NFUN_130__(__NFUN_255__(GestureAnim, 'None'), __NFUN_255__(GestureAnim, 'None')))
	{
		MyPawn.__NFUN_259__(GestureAnim, AnimRate, 0.1500000);
	}
	switch(DialogLine.Speaker)
	{
		// End:0x153
		case 0:
			MyPawn.__NFUN_264__(Line, 5, 1.0000000, false, 300.0000000);
			// End:0x1A2
			break;
		// End:0x179
		case 1:
			CustomerPawn.__NFUN_264__(Line, 5, 1.0000000, false, 300.0000000);
			// End:0x1A2
			break;
		// End:0x19F
		case 2:
			CustomerPawn.__NFUN_264__(Line, 5, 1.0000000, false, 300.0000000);
			// End:0x1A2
			break;
		// End:0xFFFF
		default:
			break;
	}
	return SayTime;
	return;
}
