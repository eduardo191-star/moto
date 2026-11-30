.class final Landroid/net/connectivity/com/android/server/NsdService$DiscoveryArgs;
.super Ljava/lang/Object;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DiscoveryArgs"
.end annotation


# instance fields
.field public final connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

.field public final discoveryRequest:Landroid/net/nsd/DiscoveryRequest;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/nsd/DiscoveryRequest;)V
    .registers 3

    .line 3030
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3031
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    .line 3032
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryArgs;->discoveryRequest:Landroid/net/nsd/DiscoveryRequest;

    return-void
.end method
