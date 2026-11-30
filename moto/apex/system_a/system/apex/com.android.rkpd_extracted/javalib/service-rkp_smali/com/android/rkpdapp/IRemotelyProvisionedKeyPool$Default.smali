.class public Lcom/android/rkpdapp/IRemotelyProvisionedKeyPool$Default;
.super Ljava/lang/Object;
.source "IRemotelyProvisionedKeyPool.java"

# interfaces
.implements Lcom/android/rkpdapp/IRemotelyProvisionedKeyPool;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/rkpdapp/IRemotelyProvisionedKeyPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 42
    const/4 v0, 0x0

    return-object v0
.end method

.method public getAttestationKey(ILjava/lang/String;)Lcom/android/rkpdapp/RemotelyProvisionedKey;
    .registers 4
    .param p1, "clientUid"    # I
    .param p2, "irpcId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 38
    const/4 v0, 0x0

    return-object v0
.end method
