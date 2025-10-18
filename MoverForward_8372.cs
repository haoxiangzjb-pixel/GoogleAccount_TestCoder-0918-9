using UnityEngine;

public class MoverForward_8372 : MonoBehaviour
{
    [SerializeField] private float moveSpeed = 5f; // Speed of movement
    [SerializeField] private Vector3 moveDirection = Vector3.forward; // Direction to move (default is forward)

    void Update()
    {
        // Move the object forward in its local space
        transform.Translate(moveDirection * moveSpeed * Time.deltaTime);
    }
}