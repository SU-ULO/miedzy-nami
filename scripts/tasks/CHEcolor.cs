using Godot;
using System;

public partial class CHEcolor : TaskWithGUI
{
    public override string GetResourceLocation()
    {
        return "res://gui/CHE-Color.tscn";
    }
    
    public override string ToString()
    {
        return "SALA CHEMICZNA: zmieszaj kolory";
    }
    
    public CHEcolor()
    {
        this.category = TaskCategory.Easy;
    }
}
