.class Landroid/net/connectivity/com/android/server/ConnectivityService$ReportedNetworkConnectivityInfo;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ReportedNetworkConnectivityInfo"
.end annotation


# instance fields
.field public final hasConnectivity:Z

.field public final isNetworkRevalidating:Z

.field public final nai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

.field public final reporterUid:I


# direct methods
.method private constructor <init>(ZZILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 5

    .line 14248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14249
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ReportedNetworkConnectivityInfo;->hasConnectivity:Z

    .line 14250
    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ReportedNetworkConnectivityInfo;->isNetworkRevalidating:Z

    .line 14251
    iput p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ReportedNetworkConnectivityInfo;->reporterUid:I

    .line 14252
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ReportedNetworkConnectivityInfo;->nai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    return-void
.end method

.method synthetic constructor <init>(ZZILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/ConnectivityService-IA;)V
    .registers 6

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/ConnectivityService$ReportedNetworkConnectivityInfo;-><init>(ZZILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method
