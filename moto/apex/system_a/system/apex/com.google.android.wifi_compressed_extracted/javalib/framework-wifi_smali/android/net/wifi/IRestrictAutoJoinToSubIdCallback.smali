.class public interface abstract Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;
.super Ljava/lang/Object;
.source "IRestrictAutoJoinToSubIdCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback$Stub;,
        Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.net.wifi.IRestrictAutoJoinToSubIdCallback"


# virtual methods
.method public abstract blacklist onRestrictionStarted(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onRestrictionsStopped()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
