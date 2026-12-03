using Godot;
using System;

public partial class ChatPanel : Control
{
    private bool originalMovement = true;
    
    public override void _Ready()
    {
        Node network = (Node)GetTree().GetRoot().GetNode("Start").Get("network");
        network.Connect("gui_sync", new Callable(this, "HandleGUISync"));
    }
    
    private void SetMovement(bool m)
    {
        Node network = (Node)GetTree().GetRoot().GetNode("Start").Get("network");
        ((Node2D)network.Get("own_player")).Set("disabled_movement", !m);
    }
    
    private bool GetMovement()
    {
        Node network = (Node)GetTree().GetRoot().GetNode("Start").Get("network");
        return !(bool)((Node2D)network.Get("own_player")).Get("disabled_movement");
    }
    
    public void show(bool state)
    {
        this.Visible = state;
        
        if(state)
        {
            GetNode("ChatContainer/Input").Call("grab_focus");
            GetNode("ChatContainer/Input").Set("editable", state);
            originalMovement = GetMovement();
            SetMovement(false);
        }
        else{
            GetNode("ChatContainer/Input").Call("release_focus");
            SetMovement(originalMovement);
        }
        
        Node GUI = GetParent().GetParent();
        GUI.Call("set_visibility", "PC", "CommunicationButtons/chat/new", 0);
    }
    
    void HandleGUISync(string guiName, Godot.Collections.Dictionary<string, Variant> data)
    {
        Node network = (Node)GetTree().GetRoot().GetNode("Start").Get("network");
        Node2D player = ((Node2D)network.Get("own_player"));
        
        if(guiName.Equals("chat"))
        {
            RichTextLabel chat = (RichTextLabel)GetNode("ChatContainer/Chat");
            if(data.ContainsKey("append"))
            {
                if(data.ContainsKey("dead"))
                {
                    if((bool)data["dead"] && !(bool)player.Get("dead"))
                    {
                        return;
                    }
                }
                chat.Text += data["append"].ToString();
            }
            else if(data.ContainsKey("set"))
            {
                chat.Text = data["set"].ToString();
            }
            
            if(!this.Visible)
            {
                Node GUI = GetParent().GetParent();
                GUI.Call("set_visibility", "PC", "CommunicationButtons/chat/new", 1);
            }
        }
    }
    
    private void OnSendPressed()
    {
        Node network = (Node)GetTree().GetRoot().GetNode("Start").Get("network");
        LineEdit input = (LineEdit)GetNode("ChatContainer/Input");
        if(input.Text != "")
        {
            network.Call(
                "request_gui_sync", "chat", new Godot.Collections.Dictionary<string, Variant>()
                {
                    ["append"]="\n["+(string)((Node2D)network.Get("own_player")).Get("username")+"]: "+input.Text,
                    ["dead"]=(bool)((Node2D)network.Get("own_player")).Get("dead")
                }
            );
        }
        
        GetNode("ChatContainer/Input").Set("text", "");
        GetNode("ChatContainer/Input").Call("grab_focus");
    }
    
    private void OnGuiInput(InputEvent e)
    {
        LineEdit input = (LineEdit)GetNode("ChatContainer/Input");
        
        if (e is InputEventKey)
        {
            InputEventKey key = (InputEventKey) e;
            if (key.Pressed && key.Keycode == Key.Enter)
            {
                OnSendPressed();
                input.Text = "";
            }
        }
    }

}
