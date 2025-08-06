package main

import(
    "net/http"
    "context"
    "strings"
    "fmt"

    "google.golang.org/genai"
    "github.com/gin-gonic/gin"
)

type QuestionRequest struct {
  Message string `json:"message"`
}
type AnswerResponse struct {
  Answer string `json:"answer"`
}

var apiKey = "GEMINI_API_KEY"

func main(){
    if apiKey == "" {
        panic("GEMINI_API_KEY env var not set")
    }

    router := gin.Default()

    router.Use(corsMiddleware())

    router.GET("/health", func(c *gin.Context){
        c.JSON(http.StatusOK, gin.H{
            "message": "VoiceLine support Assistant is up and running",
        })
    })

    router.POST("/ask", func(c *gin.Context){
        var req QuestionRequest
        if err := c.ShouldBindJSON(&req); err != nil {
            c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid JSON"})
            return
        }

        answer, err := generateAnswer(req.Message, apiKey)
        if err != nil {
            c.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
            return
        }

        c.JSON(http.StatusOK, AnswerResponse{Answer: answer})
    })

    router.Run(":8000")

}

func generateAnswer(userInput, apiKey string) (string, error) {
  ctx := context.Background()
  client, err := genai.NewClient(ctx, &genai.ClientConfig{APIKey: apiKey})
  if err != nil {
    return "", err
  }

  prompt := fmt.Sprintf(`You are an expert AI assistant that processes technical support tickets.

  Your task is to return a valid JSON object with the following fields:
  1. summary: A short (1–2 sentence) summary of the issue.
  2. priority: One of "low", "medium", or "high".
  3. helpfulNotes: A A short (1–2 sentence) technical explanation that helps a human moderator resolve the issue. Include links if useful.
  4. relatedSkills: An array of relevant skills required to solve the issue (e.g., ["React", "MongoDB"]).

  IMPORTANT:
  - Respond with *only* valid raw JSON.
  - Do NOT include markdown, code fences, comments, or any extra formatting.
  - The format must be a raw JSON object.

  Repeat: Do not wrap your output in markdown or code fences.

  Example output:
  {
    "summary": "Short summary of the ticket",
    "priority": "high",
    "helpfulNotes": "Here are useful tips...",
    "relatedSkills": ["React", "Node.js"]
  }
  ---

  Now analyze the following ticket and return the result as JSON:

  Ticket Title: %s`, userInput)

  resp, err := client.Models.GenerateContent(ctx, "gemini-2.5-flash", genai.Text(prompt), nil)
  if err != nil {
    return "", err
  }

  return strings.TrimSpace(resp.Text()), nil
}



func corsMiddleware() gin.HandlerFunc {
	return func(c *gin.Context) {
		c.Writer.Header().Set("Access-Control-Allow-Origin", "*")
		c.Writer.Header().Set("Access-Control-Allow-Methods", "POST, OPTIONS")
		c.Writer.Header().Set("Access-Control-Allow-Headers", "Content-Type")
		if c.Request.Method == "OPTIONS" {
			c.AbortWithStatus(204)
			return
		}
		c.Next()
	}
}