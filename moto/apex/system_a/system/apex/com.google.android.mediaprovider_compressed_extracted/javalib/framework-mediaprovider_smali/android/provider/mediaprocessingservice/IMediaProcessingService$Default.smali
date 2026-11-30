.class public Landroid/provider/mediaprocessingservice/IMediaProcessingService$Default;
.super Ljava/lang/Object;
.source "IMediaProcessingService.java"

# interfaces
.implements Landroid/provider/mediaprocessingservice/IMediaProcessingService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/mediaprocessingservice/IMediaProcessingService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 65
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getEmbeddingVectorForSearchText(Ljava/lang/String;Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;)V
    .registers 3
    .param p1, "searchQuery"    # Ljava/lang/String;
    .param p2, "callback"    # Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 62
    return-void
.end method

.method public blacklist getProcessingLimit()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 37
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getProcessingRequestedPerMediaType()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist processMedia(Ljava/util/List;Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;)V
    .registers 3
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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 52
    .local p1, "mediaProcessingRequests":Ljava/util/List;, "Ljava/util/List<Landroid/provider/mediaprocessingservice/MediaProcessingRequest;>;"
    return-void
.end method
