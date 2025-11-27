using UnityEngine;

public class BulletController : MonoBehaviour
{
    public float speed = 10.0f;
    public Vector3 direction;
    public float lifetime = 5.0f;

    void Start()
    {
        // Destroy the bullet after a certain amount of time
        Destroy(gameObject, lifetime);
    }

    void Update()
    {
        // Move the bullet in the specified direction
        transform.position += direction * speed * Time.deltaTime;
    }

    void OnTriggerEnter2D(Collider2D other)
    {
        // Check if the bullet hit the player
        if (other.CompareTag("Player"))
        {
            // Destroy the player
            Destroy(other.gameObject);
            // Destroy the bullet
            Destroy(gameObject);
        }
    }
}
