using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class PlayerMovement : MonoBehaviour {

    public float speed = 200f;
    public float rotationSpeed = 90f;

    public Animator head;
    public Animator torso;
    public Animator legs;

    private Rigidbody rb;

	// Use this for initialization
	void Start () {
        rb = GetComponent<Rigidbody>();
	}
	
	// Update is called once per frame
	void Update () {
        float v = Input.GetAxis("Vertical");
        float h = Input.GetAxis("Horizontal");

        if(v == 0)
        {
            head.SetBool("isRunning", false);
            torso.SetBool("isRunning", false);
            legs.SetBool("isRunning", false);
        }
        else
        {
            head.SetBool("isRunning", true);
            torso.SetBool("isRunning", true);
            legs.SetBool("isRunning", true);
        }
        float y = rb.rotation.eulerAngles.y;
        rb.rotation = Quaternion.Euler(0, y+h*rotationSpeed*Time.deltaTime, 0);
        //rb.velocity = new Vector3(0, 0, 10);
        rb.velocity = new Vector3(v*speed*Time.deltaTime*Mathf.Sin(Mathf.Deg2Rad * rb.rotation.eulerAngles.y),rb.velocity.y,v*speed*Time.deltaTime*Mathf.Cos(Mathf.Deg2Rad * rb.rotation.eulerAngles.y));
    }
}
