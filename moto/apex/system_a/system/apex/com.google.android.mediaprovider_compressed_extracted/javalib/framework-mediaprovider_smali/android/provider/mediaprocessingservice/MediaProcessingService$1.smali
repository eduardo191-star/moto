.class Landroid/provider/mediaprocessingservice/MediaProcessingService$1;
.super Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub;
.source "MediaProcessingService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/mediaprocessingservice/MediaProcessingService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/provider/mediaprocessingservice/MediaProcessingService;


# direct methods
.method constructor blacklist <init>(Landroid/provider/mediaprocessingservice/MediaProcessingService;)V
    .registers 2
    .param p1, "this$0"    # Landroid/provider/mediaprocessingservice/MediaProcessingService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 119
    iput-object p1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1;->this$0:Landroid/provider/mediaprocessingservice/MediaProcessingService;

    invoke-direct {p0}, Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist getEmbeddingVectorForSearchText(Ljava/lang/String;Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;)V
    .registers 5
    .param p1, "searchQuery"    # Ljava/lang/String;
    .param p2, "callback"    # Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;

    .line 159
    new-instance v0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$2;

    invoke-direct {v0, p0, p2}, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$2;-><init>(Landroid/provider/mediaprocessingservice/MediaProcessingService$1;Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;)V

    .line 179
    .local v0, "receiver":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/provider/mediaprocessingservice/QueryProcessingResponse;Landroid/provider/mediaprocessingservice/ErrorMessage;>;"
    iget-object v1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1;->this$0:Landroid/provider/mediaprocessingservice/MediaProcessingService;

    invoke-virtual {v1, p1, v0}, Landroid/provider/mediaprocessingservice/MediaProcessingService;->onGetEmbeddingVectorForSearchText(Ljava/lang/String;Landroid/os/OutcomeReceiver;)V

    .line 180
    return-void
.end method

.method public blacklist getProcessingLimit()I
    .registers 2

    .line 127
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1;->this$0:Landroid/provider/mediaprocessingservice/MediaProcessingService;

    invoke-virtual {v0}, Landroid/provider/mediaprocessingservice/MediaProcessingService;->onGetProcessingLimit()I

    move-result v0

    return v0
.end method

.method public blacklist getProcessingRequestedPerMediaType()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1;->this$0:Landroid/provider/mediaprocessingservice/MediaProcessingService;

    invoke-virtual {v0}, Landroid/provider/mediaprocessingservice/MediaProcessingService;->onProcessingRequestedPerMediaType()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public blacklist processMedia(Ljava/util/List;Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;)V
    .registers 5
    .param p2, "callback"    # Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/MediaProcessingRequest;",
            ">;",
            "Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;",
            ")V"
        }
    .end annotation

    .line 133
    .local p1, "mediaProcessingRequests":Ljava/util/List;, "Ljava/util/List<Landroid/provider/mediaprocessingservice/MediaProcessingRequest;>;"
    new-instance v0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$1;

    invoke-direct {v0, p0, p2}, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$1;-><init>(Landroid/provider/mediaprocessingservice/MediaProcessingService$1;Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;)V

    .line 153
    .local v0, "receiver":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Landroid/provider/mediaprocessingservice/MediaProcessingResponse;>;Landroid/provider/mediaprocessingservice/ErrorMessage;>;"
    iget-object v1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1;->this$0:Landroid/provider/mediaprocessingservice/MediaProcessingService;

    invoke-virtual {v1, p1, v0}, Landroid/provider/mediaprocessingservice/MediaProcessingService;->onProcessMedia(Ljava/util/List;Landroid/os/OutcomeReceiver;)V

    .line 154
    return-void
.end method
