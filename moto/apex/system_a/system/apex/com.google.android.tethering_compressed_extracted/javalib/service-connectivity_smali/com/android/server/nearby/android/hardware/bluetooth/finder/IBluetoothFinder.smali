.class public interface abstract Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;
.super Ljava/lang/Object;
.source "IBluetoothFinder.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder$Stub;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 242
    const-string v2, "android$hardware$bluetooth$finder$IBluetoothFinder"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getInterfaceVersion()I
.end method

.method public abstract getPoweredOffFinderMode()Z
.end method

.method public abstract sendEids([Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;)V
.end method

.method public abstract setPoweredOffFinderMode(Z)V
.end method
