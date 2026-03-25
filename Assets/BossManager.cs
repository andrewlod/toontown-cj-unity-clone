using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class BossManager : MonoBehaviour {

    public static BossManager instance = null;

    public Cog[] cogs;

    public void CheckStuns()
    {
        int count = 0;
        foreach(Cog cog in cogs)
        {
            if (cog.stunned) count++;
        }
        Debug.Log("Stunned: " + count);
        if (count < cogs.Length) return;
        Debug.Log("All cogs stunned");
        
    }

	// Use this for initialization
	void Start () {
        if(instance == null)
        {
            instance = this;
        }
        else
        {
            Destroy(gameObject);
        }
	}
	
	// Update is called once per frame
	void Update () {
		
	}
}
