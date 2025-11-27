using UnityEngine;
using UnityEngine.SceneManagement;

public class GameManager : MonoBehaviour
{
    public GameObject enemyPrefab;
    public GameObject playerPrefab;
    public int numberOfEnemies = 5;
    public Vector2 spawnArea = new Vector2(10, 10);

    private GameObject player;

    void Start()
    {
        // Spawn the player
        player = Instantiate(playerPrefab, Vector3.zero, Quaternion.identity);
        player.tag = "Player"; // Make sure the player has the "Player" tag

        // Spawn enemies
        for (int i = 0; i < numberOfEnemies; i++)
        {
            SpawnEnemy();
        }
    }

    void Update()
    {
        // Check if the player is destroyed
        if (player == null)
        {
            // Restart the game
            SceneManager.LoadScene(SceneManager.GetActiveScene().name);
        }
    }

    void SpawnEnemy()
    {
        // Generate a random position within the spawn area
        float spawnX = Random.Range(-spawnArea.x, spawnArea.x);
        float spawnY = Random.Range(-spawnArea.y, spawnArea.y);
        Vector3 spawnPosition = new Vector3(spawnX, spawnY, 0);

        // Instantiate the enemy and set its player reference
        GameObject enemy = Instantiate(enemyPrefab, spawnPosition, Quaternion.identity);
        EnemyController enemyController = enemy.GetComponent<EnemyController>();
        if (enemyController != null && player != null)
        {
            enemyController.player = player.transform;
        }
    }
}
