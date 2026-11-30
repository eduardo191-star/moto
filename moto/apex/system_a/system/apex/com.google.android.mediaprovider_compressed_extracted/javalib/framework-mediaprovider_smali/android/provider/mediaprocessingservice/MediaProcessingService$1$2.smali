.class Landroid/provider/mediaprocessingservice/MediaProcessingService$1$2;
.super Ljava/lang/Object;
.source "MediaProcessingService.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/provider/mediaprocessingservice/MediaProcessingService$1;->getEmbeddingVectorForSearchText(Ljava/lang/String;Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Landroid/provider/mediaprocessingservice/QueryProcessingResponse;",
        "Landroid/provider/mediaprocessingservice/ErrorMessage;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic blacklist val$callback:Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;


# direct methods
.method constructor blacklist <init>(Landroid/provider/mediaprocessingservice/MediaProcessingService$1;Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;)V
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

    .line 160
    iput-object p2, p0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$2;->val$callback:Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onError(Landroid/provider/mediaprocessingservice/ErrorMessage;)V
    .registers 5
    .param p1, "error"    # Landroid/provider/mediaprocessingservice/ErrorMessage;

    .line 173
    :try_start_0
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$2;->val$callback:Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;

    invoke-interface {v0, p1}, Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;->onError(Landroid/provider/mediaprocessingservice/ErrorMessage;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 176
    goto :goto_e

    .line 174
    :catch_6
    move-exception v0

    .line 175
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "MediaProcessingService"

    const-string v2, "Failed to send error"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 177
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

    .line 160
    check-cast p1, Landroid/provider/mediaprocessingservice/ErrorMessage;

    invoke-virtual {p0, p1}, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$2;->onError(Landroid/provider/mediaprocessingservice/ErrorMessage;)V

    return-void
.end method

.method public blacklist onResult(Landroid/provider/mediaprocessingservice/QueryProcessingResponse;)V
    .registers 5
    .param p1, "result"    # Landroid/provider/mediaprocessingservice/QueryProcessingResponse;

    .line 164
    :try_start_0
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$2;->val$callback:Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;

    invoke-interface {v0, p1}, Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;->onResult(Landroid/provider/mediaprocessingservice/QueryProcessingResponse;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 167
    goto :goto_e

    .line 165
    :catch_6
    move-exception v0

    .line 166
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "MediaProcessingService"

    const-string v2, "Failed to send result"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 168
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_e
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

    .line 160
    check-cast p1, Landroid/provider/mediaprocessingservice/QueryProcessingResponse;

    invoke-virtual {p0, p1}, Landroid/provider/mediaprocessingservice/MediaProcessingService$1$2;->onResult(Landroid/provider/mediaprocessingservice/QueryProcessingResponse;)V

    return-void
.end method
