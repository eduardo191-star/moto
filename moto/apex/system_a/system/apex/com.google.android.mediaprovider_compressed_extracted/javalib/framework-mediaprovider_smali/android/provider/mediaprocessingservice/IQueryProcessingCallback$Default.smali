.class public Landroid/provider/mediaprocessingservice/IQueryProcessingCallback$Default;
.super Ljava/lang/Object;
.source "IQueryProcessingCallback.java"

# interfaces
.implements Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;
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

.method public blacklist onResult(Landroid/provider/mediaprocessingservice/QueryProcessingResponse;)V
    .registers 2
    .param p1, "response"    # Landroid/provider/mediaprocessingservice/QueryProcessingResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 26
    return-void
.end method
