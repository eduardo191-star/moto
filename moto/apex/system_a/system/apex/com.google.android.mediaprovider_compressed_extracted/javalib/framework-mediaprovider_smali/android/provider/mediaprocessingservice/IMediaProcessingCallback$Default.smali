.class public Landroid/provider/mediaprocessingservice/IMediaProcessingCallback$Default;
.super Ljava/lang/Object;
.source "IMediaProcessingCallback.java"

# interfaces
.implements Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 37
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist onError(Landroid/provider/mediaprocessingservice/ErrorMessage;)V
    .registers 2
    .param p1, "error"    # Landroid/provider/mediaprocessingservice/ErrorMessage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 34
    return-void
.end method

.method public blacklist onResult(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/MediaProcessingResponse;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 26
    .local p1, "responses":Ljava/util/List;, "Ljava/util/List<Landroid/provider/mediaprocessingservice/MediaProcessingResponse;>;"
    return-void
.end method
