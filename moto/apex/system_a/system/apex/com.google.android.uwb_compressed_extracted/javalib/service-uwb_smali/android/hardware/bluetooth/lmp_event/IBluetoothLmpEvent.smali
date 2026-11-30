.class public interface abstract Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;
.super Ljava/lang/Object;
.source "IBluetoothLmpEvent.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 224
    const-string v2, "android$hardware$bluetooth$lmp_event$IBluetoothLmpEvent"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract registerForLmpEvents(Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback;B[B[B)V
.end method

.method public abstract unregisterLmpEvents(B[B)V
.end method
