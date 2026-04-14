using UnityEngine;

public class MoveForward_6d2007a8 : MonoBehaviour
{
    [SerializeField] private float speed = 5f;

    void Update()
    {
        // Move the object forward in its local space
        transform.Translate(Vector3.forward * speed * Time.deltaTime);
    }
}
