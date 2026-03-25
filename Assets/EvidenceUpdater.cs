using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;

public class EvidenceUpdater : MonoBehaviour {

    public float evidenceSpeed = 500f;
    public SkinnedMeshRenderer mesh;
    public Animator head;
    public Animator torso;
    public Animator legs;
    Matrix4x4 localToWorld;
    public GameObject evidence;
    private GameObject evidenceOnHand = null;
    public Transform reference;
    private Rigidbody rb;
    float timeStart;
    float currentPowerY;
    float currentPowerX;
    public Image fillBar;
    public bool negateNext = false;
    public bool justThrew = false;
    private Projectile proj;
    

	// Use this for initialization
	void Start () {
        localToWorld = mesh.transform.localToWorldMatrix;
        fillBar.type = Image.Type.Filled;
        fillBar.fillMethod = Image.FillMethod.Horizontal;
    }
	
    private bool isPlaying(string name)
    {
        int len = torso.GetCurrentAnimatorClipInfoCount(0);
        for(int i = 0; i < len; i++)
        {
            if (torso.GetCurrentAnimatorClipInfo(0)[i].clip.name == name) return true;
        }

        return false;
    }

    private bool isPlayingOnly(string name)
    {
        int len = torso.GetCurrentAnimatorClipInfoCount(0);
        if (len > 1) return false;
        if (torso.GetCurrentAnimatorClipInfo(0)[0].clip.name == name) return true;

        return false;
    }

    public void WrapperEnd()
    {
        if (negateNext)
        {
            negateNext = false;
            return;
        }
        StartCoroutine("EvidenceEnd");
    }

    public void EvidenceStart()
    {
        if (evidenceOnHand == null && !justThrew)
        {
            justThrew = true;
            head.SetBool("isThrowing", true);
            torso.SetBool("isThrowing", true);
            legs.SetBool("isThrowing", true);
            evidenceOnHand = Instantiate(evidence, null);
            rb = evidenceOnHand.GetComponent<Rigidbody>();
            proj = evidenceOnHand.GetComponent<Projectile>();
            proj.collision = false;
            rb.isKinematic = true;
            Mesh baked = new Mesh();
            mesh.BakeMesh(baked);
            Vector3 relPos = localToWorld.MultiplyPoint3x4(baked.vertices[130]) / 100f;
            evidenceOnHand.transform.position = Quaternion.AngleAxis(transform.rotation.eulerAngles.y, Vector3.up) * relPos + reference.position;
            timeStart = Time.time;
        }
        else
        {
            negateNext = true;
        }
    }

    public IEnumerator EvidenceEnd()
    {
        Debug.Log("EvidenceEnd{");
        int deltaTime = (int)((Time.time - timeStart) * 200) % 200;
        if (deltaTime > 100)
        {
            deltaTime = 200 - deltaTime;
        }

        currentPowerX = -0.63f * deltaTime;
        currentPowerY = 0.07f * deltaTime;
        while (!isPlaying("Armature|BeginThrow")) yield return new WaitForSeconds(0.001f);
        head.SetBool("isThrowing", false);
        torso.SetBool("isThrowing", false);
        legs.SetBool("isThrowing", false);
        Debug.Log("}EvidenceEnd");
        justThrew = false;
        yield return null;
    }

    // Update is called once per frame
    void Update() {
        if (Input.GetKeyDown(KeyCode.Delete))
        {
            EvidenceStart();
            
        }
        else if (evidenceOnHand != null)
        {

            if (Input.GetKeyUp(KeyCode.Delete))
            {
                WrapperEnd();
            }
            AnimatorClipInfo[] animClips = torso.GetCurrentAnimatorClipInfo(0);
            if (isPlaying("Armature|BeginThrow"))
            {
                int deltaTime = (int)((Time.time - timeStart) * 200) % 200;
                if (deltaTime > 100)
                {
                    deltaTime = 200 - deltaTime;
                }
                fillBar.fillAmount = deltaTime / 100f;
            }
            if (!justThrew && isPlayingOnly("Armature|EndThrow.001") && torso.GetCurrentAnimatorStateInfo(0).normalizedTime >= 0.65f) {
                rb.isKinematic = false;
                Debug.Log(currentPowerX);
                proj.collision = true;
                proj = null;
                rb.velocity = new Vector3(Mathf.Sin(transform.rotation.eulerAngles.y * Mathf.Deg2Rad) *(evidenceSpeed + currentPowerX),
                    13+currentPowerY, Mathf.Cos(transform.rotation.eulerAngles.y * Mathf.Deg2Rad) * (evidenceSpeed+currentPowerX));
                evidenceOnHand = null;
                
            }
            else
            {
                Mesh baked = new Mesh();
                mesh.BakeMesh(baked);
                Vector3 relPos = localToWorld.MultiplyPoint3x4(baked.vertices[130]) / 100f;
                evidenceOnHand.transform.position = Quaternion.AngleAxis(transform.rotation.eulerAngles.y, Vector3.up) * relPos + reference.position;
            }
        }
    }
}
