using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class Cog : MonoBehaviour {

    public bool stunned = false;
    public Animator anim;

    private void OnTriggerEnter(Collider other)
    {
        if (other.CompareTag("Projectile"))
        {
            if (!other.GetComponent<Projectile>().collision) return;
            stunned = true;
            Invoke("Unstun", 6);
            anim.enabled = false;
            BossManager.instance.CheckStuns();
            Destroy(other.gameObject);
        }
    }

    void Unstun()
    {
        stunned = false;
        anim.enabled = true;
    }

    // Use this for initialization
    void Start () {
		
	}
	
	// Update is called once per frame
	void Update () {
		
	}
}
