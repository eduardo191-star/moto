.class Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ConnectivityReportEvent"
.end annotation


# instance fields
.field private final mExtras:Landroid/os/PersistableBundle;

.field private final mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

.field private final mTimestampMillis:J


# direct methods
.method static bridge synthetic -$$Nest$fgetmExtras(Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;)Landroid/os/PersistableBundle;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;->mExtras:Landroid/os/PersistableBundle;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNai(Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTimestampMillis(Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;->mTimestampMillis:J

    return-wide v0
.end method

.method private constructor <init>(JLandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/os/PersistableBundle;)V
    .registers 5

    .line 14227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14228
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;->mTimestampMillis:J

    .line 14229
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    .line 14230
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;->mExtras:Landroid/os/PersistableBundle;

    return-void
.end method

.method synthetic constructor <init>(JLandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/os/PersistableBundle;Landroid/net/connectivity/com/android/server/ConnectivityService-IA;)V
    .registers 6

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;-><init>(JLandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/os/PersistableBundle;)V

    return-void
.end method
