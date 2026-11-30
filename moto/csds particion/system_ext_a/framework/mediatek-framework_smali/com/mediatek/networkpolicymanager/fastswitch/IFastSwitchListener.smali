.class public interface abstract Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;
.super Ljava/lang/Object;
.source "IFastSwitchListener.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;,
        Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "com.mediatek.networkpolicymanager.fastswitch.IFastSwitchListener"


# virtual methods
.method public abstract blacklist onFastSwitchInfoNotify(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onNativeFastSwitchServiceDied()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
