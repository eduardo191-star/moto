.class Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;
.super Ljava/lang/Object;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "OffloadEngineInfo"
.end annotation


# instance fields
.field final mConnector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

.field final mInterfaceName:Ljava/lang/String;

.field final mOffloadCapabilities:J

.field final mOffloadEngine:Landroid/net/connectivity/android/net/nsd/IOffloadEngine;

.field final mOffloadType:J


# direct methods
.method constructor <init>(Landroid/net/connectivity/android/net/nsd/IOffloadEngine;Ljava/lang/String;JJLandroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;)V
    .registers 8

    .line 313
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 314
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mOffloadEngine:Landroid/net/connectivity/android/net/nsd/IOffloadEngine;

    .line 315
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mInterfaceName:Ljava/lang/String;

    .line 316
    iput-wide p3, p0, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mOffloadCapabilities:J

    .line 317
    iput-wide p5, p0, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mOffloadType:J

    .line 318
    iput-object p7, p0, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mConnector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    return-void
.end method
