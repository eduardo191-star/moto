.class public Landroid/os/IProfilingService$Default;
.super Ljava/lang/Object;
.source "IProfilingService.java"

# interfaces
.implements Landroid/os/IProfilingService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/os/IProfilingService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 29
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist generalListenerAdded()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 20
    return-void
.end method

.method public blacklist receiveFileDescriptor(Landroid/os/ParcelFileDescriptor;JJ)V
    .registers 6
    .param p1, "fileDescriptor"    # Landroid/os/ParcelFileDescriptor;
    .param p2, "keyMostSigBits"    # J
    .param p4, "keyLeastSigBits"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 26
    return-void
.end method

.method public blacklist registerResultsCallback(ZLandroid/os/IProfilingResultCallback;)V
    .registers 3
    .param p1, "isGeneralCallback"    # Z
    .param p2, "callback"    # Landroid/os/IProfilingResultCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 17
    return-void
.end method

.method public blacklist requestCancel(JJ)V
    .registers 5
    .param p1, "keyMostSigBits"    # J
    .param p3, "keyLeastSigBits"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 23
    return-void
.end method

.method public blacklist requestProfiling(ILandroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;)V
    .registers 10
    .param p1, "profilingType"    # I
    .param p2, "params"    # Landroid/os/Bundle;
    .param p3, "filePath"    # Ljava/lang/String;
    .param p4, "tag"    # Ljava/lang/String;
    .param p5, "keyMostSigBits"    # J
    .param p7, "keyLeastSigBits"    # J
    .param p9, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 14
    return-void
.end method
