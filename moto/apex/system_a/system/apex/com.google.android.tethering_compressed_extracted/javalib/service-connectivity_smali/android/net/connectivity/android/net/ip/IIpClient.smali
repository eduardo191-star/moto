.class public interface abstract Landroid/net/connectivity/android/net/ip/IIpClient;
.super Ljava/lang/Object;
.source "IIpClient.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/ip/IIpClient$Stub;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 563
    const-string v2, "android$net$ip$IIpClient"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/android/net/ip/IIpClient;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract setHttpProxy(Landroid/net/ProxyInfo;)V
.end method

.method public abstract setTcpBufferSizes(Ljava/lang/String;)V
.end method

.method public abstract shutdown()V
.end method

.method public abstract startProvisioning(Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable;)V
.end method
