.class Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NetworkTestedResults"
.end annotation


# instance fields
.field private final mNetId:I

.field private final mRedirectUrl:Ljava/lang/String;

.field private final mTestResult:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmRedirectUrl(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;->mRedirectUrl:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTestResult(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;->mTestResult:I

    return p0
.end method

.method private constructor <init>(IIJLjava/lang/String;)V
    .registers 6

    .line 14210
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14211
    iput p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;->mNetId:I

    .line 14212
    iput p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;->mTestResult:I

    .line 14213
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;->mRedirectUrl:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(IIJLjava/lang/String;Landroid/net/connectivity/com/android/server/ConnectivityService-IA;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;-><init>(IIJLjava/lang/String;)V

    return-void
.end method
