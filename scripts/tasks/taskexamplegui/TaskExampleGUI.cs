using Godot;
using System;

public partial class TaskExampleGUI : TaskWithGUI
{
    public override string GetResourceLocation()
    {
        return "res://gui/INF-Update.tscn";
    }
    
    public override string ToString()
    {
        return "SALA INFORMATYCZNA: zaktualizuj komputer";
    }
    
    public TaskExampleGUI()
    {
        this.category = TaskCategory.Easy;
    }
}
