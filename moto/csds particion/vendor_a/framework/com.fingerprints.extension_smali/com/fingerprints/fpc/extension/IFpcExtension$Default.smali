.class public Lcom/fingerprints/fpc/extension/IFpcExtension$Default;
.super Ljava/lang/Object;
.source "IFpcExtension.java"

# interfaces
.implements Lcom/fingerprints/fpc/extension/IFpcExtension;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/fpc/extension/IFpcExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 36
    const/4 v0, 0x0

    return-object v0
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 32
    const-string v0, ""

    return-object v0
.end method

.method public getInterfaceVersion()I
    .registers 2

    .line 28
    const/4 v0, 0x0

    return v0
.end method

.method public request(I[B)I
    .registers 4
    .param p1, "requestId"    # I
    .param p2, "params1"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 20
    const/4 v0, 0x0

    return v0
.end method

.method public setCallback(Lcom/fingerprints/fpc/extension/IFpcExtensionCallback;)I
    .registers 3
    .param p1, "callback"    # Lcom/fingerprints/fpc/extension/IFpcExtensionCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    const/4 v0, 0x0

    return v0
.end method
