using Godot;
using System;

public partial class PHYsuwmiarka : TaskWithGUI
{
    public override string GetResourceLocation()
    {
        return "res://gui/PHY-suwmiarka.tscn";
    }
    
    public override string ToString()
    {
        return "SALA FIZYCZNA: zmierz długość bloczka";
    }
    
    public PHYsuwmiarka()
    {
        this.category = TaskCategory.Easy;
    }
}
