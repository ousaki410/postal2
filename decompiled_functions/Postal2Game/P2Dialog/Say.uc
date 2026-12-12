Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Dialog.Say'
function Say()
{
	local @NULL Pawn;

	Duration = 0.0000000;
	// End:0x2C3
	if(__NFUN_151__(Line.Sounds.Length, 0))
	{
		// End:0x5A
		if(bIndexValid)
		{
			// End:0x57
			if(__NFUN_130__(__NFUN_153__(SpecIndex, 0), __NFUN_150__(SpecIndex, Line.Sounds.Length)))
			{
				Line.i = SpecIndex;
			}			
		}
		else
		{
			// End:0xA8
			if(__NFUN_151__(Line.Sounds.Length, 1))
			{
				Line.i = int(__NFUN_173__(float(__NFUN_146__(__NFUN_146__(Line.i, __NFUN_167__(__NFUN_147__(Line.Sounds.Length, 1))), 1)), float(Line.Sounds.Length)));
			}
		}
		// End:0xE3
		if(__NFUN_114__(Line.Sounds[Line.i].Snd, none))
		{
			LoadDynSound(Line.Sounds[Line.i]);
		}
		// End:0x105
		if(bImportant)
		{
			UseVolume = 1.0000000;
			UseRadius = 256.0000000;			
		}
		else
		{
			UseVolume = 0.9000000;
			UseRadius = 128.0000000;
		}
		__NFUN_182__(UseVolume, VolumeMult);
		// End:0x2C3
		if(__NFUN_119__(Line.Sounds[Line.i].Snd, none))
		{
			// End:0x1EA
			if(__NFUN_130__(BleepFoulLanguage, __NFUN_177__(Line.Sounds[Line.i].BleepTime1, 0.0000000)))
			{
				GetBleeper().Bleep(Pawn, __NFUN_174__(UseVolume, 0.2500000), UseRadius, Line.Sounds[Line.i].BleepTime1, Line.Sounds[Line.i].BleepTime2, Line.Sounds[Line.i].BleepTime3);
			}
			// End:0x24A
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Pawn), none), __NFUN_119__(P2MoCapPawn(Pawn).myHead, none)), P2Pawn(Pawn).bHasHead))
			{
				UseActor = P2MoCapPawn(Pawn).myHead;				
			}
			else
			{
				UseActor = Pawn;
			}
			Pawn.__NFUN_264__(Line.Sounds[Line.i].Snd, 5, UseVolume, false, UseRadius, Pitch);
			Duration = __NFUN_172__(Pawn.GetSoundDuration(Line.Sounds[Line.i].Snd), Pitch);
		}
	}
	return Duration;
	return;
}
