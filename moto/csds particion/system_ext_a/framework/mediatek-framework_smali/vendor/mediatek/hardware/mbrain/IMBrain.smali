.class public interface abstract Lvendor/mediatek/hardware/mbrain/IMBrain;
.super Ljava/lang/Object;
.source "IMBrain.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;,
        Lvendor/mediatek/hardware/mbrain/IMBrain$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String;

.field public static final blacklist HASH:Ljava/lang/String; = "a2f1afa1d6ee2157fe60786fde5f5b45ad3f7267"

.field public static final blacklist VERSION:I = 0x5


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 448
    const/16 v0, 0x24

    const/16 v1, 0x2e

    const-string v2, "vendor$mediatek$hardware$mbrain$IMBrain"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lvendor/mediatek/hardware/mbrain/IMBrain;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract blacklist GetRegisterToken(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist IsMBrainSupport()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist Notify(BLvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist NotifyExt(ILvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist RegisterCallback(BLvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist RegisterCallbackByHashID(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist UnRegisterCallback(BLvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist UnRegisterCallbackByHashID(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist getInterfaceHash()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist getInterfaceVersion()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
