.class public interface abstract Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;
.super Ljava/lang/Object;
.source "ILocalOnlyDisconnectionStatusListener.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Stub;,
        Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.net.wifi.ILocalOnlyDisconnectionStatusListener"


# virtual methods
.method public abstract blacklist onDisconnectionStatus(Landroid/net/wifi/WifiNetworkSpecifier;ZI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
