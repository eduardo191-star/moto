.class Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;
.super Ljava/lang/Object;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ListenerArgs"
.end annotation


# instance fields
.field public final connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

.field public final serviceInfo:Landroid/net/nsd/NsdServiceInfo;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/nsd/NsdServiceInfo;)V
    .registers 3

    .line 2998
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2999
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    .line 3000
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    return-void
.end method
