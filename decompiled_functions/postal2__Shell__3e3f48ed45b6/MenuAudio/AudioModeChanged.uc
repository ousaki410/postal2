Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAudio.AudioModeChanged'
function AudioModeChanged()
{
	local string NewAudioMode;

	// End:0x40B
	if(bUpdate)
	{
		NewAudioMode = AudioModeCombo.GetValue();
		// End:0x116
		if(__NFUN_122__(NewAudioMode, AudioModes[3]))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice UseEAX"), "false"));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice Use3DSound"), "false"));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice CompatibilityMode"), "true"));			
		}
		else
		{
			// End:0x20E
			if(__NFUN_122__(NewAudioMode, AudioModes[0]))
			{
				GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice UseEAX"), "false"));
				GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice Use3DSound"), "false"));
				GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice CompatibilityMode"), "false"));				
			}
			else
			{
				// End:0x30B
				if(__NFUN_122__(NewAudioMode, AudioModes[1]))
				{
					GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice UseEAX"), "false"));
					GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice Use3DSound"), "true"));
					GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice CompatibilityMode"), "false"));
					ShowPerformanceWarning();					
				}
				else
				{
					// End:0x405
					if(__NFUN_122__(NewAudioMode, AudioModes[2]))
					{
						GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice UseEAX"), "true"));
						GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice Use3DSound"), "true"));
						GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice CompatibilityMode"), "false"));
						ShowPerformanceWarning();
					}
				}
			}
		}
		RebootAudio();
	}
	return;
}
