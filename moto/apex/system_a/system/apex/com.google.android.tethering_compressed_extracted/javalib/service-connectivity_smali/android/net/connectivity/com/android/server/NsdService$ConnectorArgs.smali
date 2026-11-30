.class Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;
.super Ljava/lang/Object;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ConnectorArgs"
.end annotation


# instance fields
.field public final callback:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

.field public final connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

.field public final packageName:Ljava/lang/String;

.field public final pid:I

.field public final uid:I

.field public final useJavaBackend:Z


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;ZIILjava/lang/String;)V
    .registers 7

    .line 2963
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2964
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    .line 2965
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->callback:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    .line 2966
    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->useJavaBackend:Z

    .line 2967
    iput p4, p0, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->uid:I

    .line 2968
    iput p5, p0, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->pid:I

    .line 2969
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->packageName:Ljava/lang/String;

    return-void
.end method
