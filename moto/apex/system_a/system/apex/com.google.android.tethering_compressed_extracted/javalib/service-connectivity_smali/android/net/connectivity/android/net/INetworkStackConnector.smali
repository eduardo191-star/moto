.class public interface abstract Landroid/net/connectivity/android/net/INetworkStackConnector;
.super Ljava/lang/Object;
.source "INetworkStackConnector.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/INetworkStackConnector$Stub;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 298
    const-string v2, "android$net$INetworkStackConnector"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/android/net/INetworkStackConnector;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract fetchIpMemoryStore(Landroid/net/connectivity/android/net/IIpMemoryStoreCallbacks;)V
.end method

.method public abstract makeIpClient(Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;)V
.end method

.method public abstract makeNetworkMonitor(Landroid/net/Network;Ljava/lang/String;Landroid/net/connectivity/android/net/INetworkMonitorCallbacks;)V
.end method
