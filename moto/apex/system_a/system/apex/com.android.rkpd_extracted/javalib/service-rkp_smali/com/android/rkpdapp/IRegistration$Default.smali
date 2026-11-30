.class public Lcom/android/rkpdapp/IRegistration$Default;
.super Ljava/lang/Object;
.source "IRegistration.java"

# interfaces
.implements Lcom/android/rkpdapp/IRegistration;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/rkpdapp/IRegistration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 84
    const/4 v0, 0x0

    return-object v0
.end method

.method public cancelGetKey(Lcom/android/rkpdapp/IGetKeyCallback;)V
    .registers 2
    .param p1, "callback"    # Lcom/android/rkpdapp/IGetKeyCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 52
    return-void
.end method

.method public getKey(ILcom/android/rkpdapp/IGetKeyCallback;)V
    .registers 3
    .param p1, "keyId"    # I
    .param p2, "callback"    # Lcom/android/rkpdapp/IGetKeyCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 45
    return-void
.end method

.method public storeUpgradedKeyAsync([B[BLcom/android/rkpdapp/IStoreUpgradedKeyCallback;)V
    .registers 4
    .param p1, "oldKeyBlob"    # [B
    .param p2, "newKeyBlob"    # [B
    .param p3, "callback"    # Lcom/android/rkpdapp/IStoreUpgradedKeyCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 81
    return-void
.end method
