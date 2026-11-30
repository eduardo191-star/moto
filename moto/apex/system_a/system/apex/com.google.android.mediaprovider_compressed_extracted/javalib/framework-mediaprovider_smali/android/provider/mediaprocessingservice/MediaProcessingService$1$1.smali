.class Landroid/provider/mediaprocessingservice/MediaProcessingService$1$1;
.super Ljava/lang/Object;
.source "MediaProcessingService.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/provider/mediaprocessingservice/MediaProcessingService$1;->processMedia(Ljava/util/List;Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Ljava/util/List<",
        "Landroid/provider/mediaprocessingservice/MediaProcessingResponse;",
        ">;",
        "Landroid/provider/mediaprocessingservice/ErrorMessage;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic blacklist val$callback:Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;


# direct methods
.method constructor blacklist <init>(Landroid/provider/mediaprocessingservice/MediaProcessingService$1;Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;)V
    .registers 3
    .param p1, "this$1"    # Landroid/provider/mediaprocessingservice/MediaProcessingService$1;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 134
    iput-object p2, p0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$1;->val$callback:Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onError(Landroid/provider/mediaprocessingservice/ErrorMessage;)V
    .registers 5
    .param p1, "error"    # Landroid/provider/mediaprocessingservice/ErrorMessage;

    .line 147
    :try_start_0
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$1;->val$callback:Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;

    invoke-interface {v0, p1}, Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;->onError(Landroid/provider/mediaprocessingservice/ErrorMessage;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 150
    goto :goto_e

    .line 148
    :catch_6
    move-exception v0

    .line 149
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "MediaProcessingService"

    const-string v2, "Failed to send error"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 151
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_e
    return-void
.end method

.method public bridge synthetic whitelist onError(Ljava/lang/Throwable;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 134
    check-cast p1, Landroid/provider/mediaprocessingservice/ErrorMessage;

    invoke-virtual {p0, p1}, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$1;->onError(Landroid/provider/mediaprocessingservice/ErrorMessage;)V

    return-void
.end method

.method public bridge synthetic whitelist onResult(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 134
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$1;->onResult(Ljava/util/List;)V

    return-void
.end method

.method public blacklist onResult(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/MediaProcessingResponse;",
            ">;)V"
        }
    .end annotation

    .line 138
    .local p1, "result":Ljava/util/List;, "Ljava/util/List<Landroid/provider/mediaprocessingservice/MediaProcessingResponse;>;"
    :try_start_0
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$1;->val$callback:Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;

    invoke-interface {v0, p1}, Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;->onResult(Ljava/util/List;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 141
    goto :goto_e

    .line 139
    :catch_6
    move-exception v0

    .line 140
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "MediaProcessingService"

    const-string v2, "Failed to send result"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 142
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_e
    return-void
.end method
