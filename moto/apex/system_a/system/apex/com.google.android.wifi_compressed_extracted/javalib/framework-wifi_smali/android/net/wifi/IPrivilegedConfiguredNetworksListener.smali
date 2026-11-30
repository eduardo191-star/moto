.class public interface abstract Landroid/net/wifi/IPrivilegedConfiguredNetworksListener;
.super Ljava/lang/Object;
.source "IPrivilegedConfiguredNetworksListener.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/IPrivilegedConfiguredNetworksListener$Stub;,
        Landroid/net/wifi/IPrivilegedConfiguredNetworksListener$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.net.wifi.IPrivilegedConfiguredNetworksListener"


# virtual methods
.method public abstract blacklist onResult(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<",
            "Landroid/net/wifi/WifiConfiguration;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
