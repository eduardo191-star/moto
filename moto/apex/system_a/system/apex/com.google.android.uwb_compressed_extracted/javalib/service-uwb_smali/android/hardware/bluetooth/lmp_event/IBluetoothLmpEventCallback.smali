.class public interface abstract Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback;
.super Ljava/lang/Object;
.source "IBluetoothLmpEventCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 227
    const-string v2, "android$hardware$bluetooth$lmp_event$IBluetoothLmpEventCallback"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getInterfaceHash()Ljava/lang/String;
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract onEventGenerated(Landroid/hardware/bluetooth/lmp_event/Timestamp;B[BBBC)V
.end method

.method public abstract onRegistered(Z)V
.end method
