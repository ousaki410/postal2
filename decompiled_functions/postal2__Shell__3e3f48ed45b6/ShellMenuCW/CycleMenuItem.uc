Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.CycleMenuItem'
function CycleMenuItem()
{
	local int offset;

	// End:0x28
	if(__NFUN_130__(__NFUN_129__(bWindowVisible), __NFUN_114__(ShellRootWindow(Root).openWindow, none)))
	{
		return;
	}
	CurrentWindow = Root.MouseWindow;
	// End:0x8A
	if(__NFUN_130__(__NFUN_119__(UWindowEditBox(CurrentWindow), none), __NFUN_119__(UWindowComboControl(UWindowEditBox(CurrentWindow).NotifyOwner), none)))
	{
		CurrentWindow = UWindowComboControl(UWindowEditBox(CurrentWindow).NotifyOwner);
	}
	// End:0x14E
	if(__NFUN_119__(UWindowComboControl(CurrentWindow), none))
	{
		i = __NFUN_146__(UWindowComboControl(CurrentWindow).GetSelectedIndex(), offset);
		// End:0xF8
		if(__NFUN_150__(i, 0))
		{
			i = __NFUN_147__(UWindowComboControl(CurrentWindow).List.Items.CountShown(), 1);			
		}
		else
		{
			// End:0x132
			if(__NFUN_151__(i, __NFUN_147__(UWindowComboControl(CurrentWindow).List.Items.CountShown(), 1)))
			{
				i = 0;
			}
		}
		UWindowComboControl(CurrentWindow).SetSelectedIndex(i);		
	}
	else
	{
		// End:0x20B
		if(__NFUN_119__(UWindowHSliderControl(CurrentWindow), none))
		{
			f = __NFUN_174__(UWindowHSliderControl(CurrentWindow).Value, float(offset));
			// End:0x1B9
			if(__NFUN_176__(f, UWindowHSliderControl(CurrentWindow).MinValue))
			{
				f = UWindowHSliderControl(CurrentWindow).MinValue;				
			}
			else
			{
				// End:0x1EF
				if(__NFUN_177__(f, UWindowHSliderControl(CurrentWindow).MaxValue))
				{
					f = UWindowHSliderControl(CurrentWindow).MaxValue;
				}
			}
			UWindowHSliderControl(CurrentWindow).SetValue(f);			
		}
		else
		{
			// End:0x2F8
			if(__NFUN_119__(UWindowListBox(CurrentWindow), none))
			{
				// End:0x28D
				if(__NFUN_154__(offset, -1))
				{
					// End:0x28A
					if(__NFUN_119__(UWindowListBox(CurrentWindow).SelectedItem.Prev.Prev, none))
					{
						UWindowListBox(CurrentWindow).SetSelectedItem(UWindowListBoxItem(UWindowListBox(CurrentWindow).SelectedItem.Prev));
					}					
				}
				else
				{
					// End:0x2E4
					if(__NFUN_119__(UWindowListBox(CurrentWindow).SelectedItem.Next, none))
					{
						UWindowListBox(CurrentWindow).SetSelectedItem(UWindowListBoxItem(UWindowListBox(CurrentWindow).SelectedItem.Next));
					}
				}
				UWindowListBox(CurrentWindow).MakeSelectedVisible();
			}
		}
	}
	return;
}
