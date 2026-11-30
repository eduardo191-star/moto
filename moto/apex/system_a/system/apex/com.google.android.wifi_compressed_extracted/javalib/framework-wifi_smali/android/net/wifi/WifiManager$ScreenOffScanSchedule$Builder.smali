.class public final Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;
.super Ljava/lang/Object;
.source "WifiManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mMovingScanInterval:Ljava/time/Duration;

.field private blacklist mScanIterations:I

.field private blacklist mScanMultiplier:I

.field private blacklist mStationaryScanInterval:Ljava/time/Duration;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmMovingScanInterval(Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;)Ljava/time/Duration;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->mMovingScanInterval:Ljava/time/Duration;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmScanIterations(Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->mScanIterations:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmScanMultiplier(Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->mScanMultiplier:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmStationaryScanInterval(Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;)Ljava/time/Duration;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->mStationaryScanInterval:Ljava/time/Duration;

    return-object p0
.end method

.method public constructor whitelist <init>()V
    .registers 4

    .line 2593
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2594
    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v2

    iput-object v2, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->mMovingScanInterval:Ljava/time/Duration;

    .line 2595
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->mStationaryScanInterval:Ljava/time/Duration;

    .line 2596
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->mScanIterations:I

    .line 2597
    iput v0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->mScanMultiplier:I

    .line 2598
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;
    .registers 3

    .line 2659
    new-instance v0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;-><init>(Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;Landroid/net/wifi/WifiManager-IA;)V

    return-object v0
.end method

.method public whitelist setMovingScanInterval(Ljava/time/Duration;)Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;
    .registers 3
    .param p1, "movingScanInterval"    # Ljava/time/Duration;

    .line 2607
    const-string v0, "movingScanInterval can\'t be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2608
    iput-object p1, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->mMovingScanInterval:Ljava/time/Duration;

    .line 2609
    return-object p0
.end method

.method public whitelist setScanIterations(I)Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;
    .registers 4
    .param p1, "scanIterations"    # I

    .line 2632
    const/4 v0, 0x1

    if-lt p1, v0, :cond_6

    .line 2635
    iput p1, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->mScanIterations:I

    .line 2636
    return-object p0

    .line 2633
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "scanIterations must be greater than 1"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setScanMultiplier(I)Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;
    .registers 4
    .param p1, "scanMultiplier"    # I

    .line 2646
    const/4 v0, 0x1

    if-lt p1, v0, :cond_6

    .line 2649
    iput p1, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->mScanMultiplier:I

    .line 2650
    return-object p0

    .line 2647
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "scanMultiplier must be greater than 1"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setStationaryScanInterval(Ljava/time/Duration;)Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;
    .registers 3
    .param p1, "stationaryScanInterval"    # Ljava/time/Duration;

    .line 2619
    const-string v0, "stationaryScanInterval can\'t be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2621
    iput-object p1, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->mStationaryScanInterval:Ljava/time/Duration;

    .line 2622
    return-object p0
.end method
