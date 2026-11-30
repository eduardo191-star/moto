.class public interface abstract Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;
.super Ljava/lang/Object;
.source "IProximityDetectionMacAddressCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback$Stub;,
        Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.net.wifi.rtt.IProximityDetectionMacAddressCallback"


# virtual methods
.method public abstract blacklist onResult(Landroid/net/MacAddress;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
