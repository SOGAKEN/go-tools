package api

import (
	"github.com/gin-gonic/gin"

	"github.com/SOGAKEN/go-tools/internal/provider/api/handlers"
	"github.com/SOGAKEN/go-tools/internal/provider/config"
	"github.com/SOGAKEN/go-tools/internal/provider/storage"
)

func SetupRoutes(r *gin.Engine, cfg *config.Config, bqClient *storage.BigQueryClient) {
	r.POST("/generate", handlers.HandleGenerate(cfg, bqClient))
}
