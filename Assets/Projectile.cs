using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class Projectile : MonoBehaviour {

    public bool collision = false;

    private void OnTriggerEnter(Collider other)
    {
        if (collision && !other.CompareTag("Player"))
        {
            Debug.Log(other.gameObject.name);
            //Destroy(gameObject);
        }
    }

    // Use this for initialization
    void Start () {
		
	}
	
	// Update is called once per frame
	void Update () {
		
	}
}
