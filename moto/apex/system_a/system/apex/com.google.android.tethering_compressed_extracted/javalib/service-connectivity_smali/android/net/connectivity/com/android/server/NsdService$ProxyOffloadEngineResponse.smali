.class Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;
.super Ljava/lang/Object;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ProxyOffloadEngineResponse"
.end annotation


# instance fields
.field public final interfaceName:Ljava/lang/String;

.field public final isServiceLost:Z

.field public final serviceInfo:Landroid/net/nsd/NsdServiceInfo;


# direct methods
.method constructor <init>(Landroid/net/nsd/NsdServiceInfo;ZLjava/lang/String;)V
    .registers 4

    .line 3010
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3011
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    .line 3012
    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;->isServiceLost:Z

    .line 3013
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;->interfaceName:Ljava/lang/String;

    return-void
.end method
