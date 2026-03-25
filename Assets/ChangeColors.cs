using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class ChangeColors : MonoBehaviour {

    public Color color;
    public GameObject[] objects;

	// Use this for initialization
	void Start () {
		foreach(GameObject obj in objects){
            obj.GetComponent<Renderer>().material.color = color;
        }
	}
	
	// Update is called once per frame
	void Update () {
		
	}
}
