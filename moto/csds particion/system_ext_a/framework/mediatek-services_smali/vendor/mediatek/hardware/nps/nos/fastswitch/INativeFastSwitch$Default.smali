.class public Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Default;
.super Ljava/lang/Object;
.source "INativeFastSwitch.java"

# interfaces
.implements Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addFastSwitchListener(Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener;)V
    .registers 2
    .param p1, "listener"    # Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 22
    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 40
    const/4 v0, 0x0

    return-object v0
.end method

.method public configFastSwitchInfo(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)V
    .registers 2
    .param p1, "info"    # Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    return-void
.end method

.method public configFastSwitchInfoWithIntResult(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)I
    .registers 3
    .param p1, "info"    # Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 28
    const/4 v0, 0x0

    return v0
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 36
    const-string v0, ""

    return-object v0
.end method

.method public getInterfaceVersion()I
    .registers 2

    .line 32
    const/4 v0, 0x0

    return v0
.end method
