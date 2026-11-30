.class public interface abstract Lcom/android/wifi/x/android/net/INetworkStackConnector;
.super Ljava/lang/Object;
.source "INetworkStackConnector.java"

# interfaces
.implements Landroid/os/IInterface;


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

    sput-object v0, Lcom/android/wifi/x/android/net/INetworkStackConnector;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract fetchIpMemoryStore(Lcom/android/wifi/x/android/net/IIpMemoryStoreCallbacks;)V
.end method

.method public abstract makeIpClient(Ljava/lang/String;Lcom/android/wifi/x/android/net/ip/IIpClientCallbacks;)V
.end method
