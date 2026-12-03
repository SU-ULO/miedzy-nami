using Godot;
using System;

public partial class GuiButton : Button
{
    private void OnButtonClicked()
    {
        TaskWithGUI.TaskWithGUICompleteTask(this);
    }
}
