.class public Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;
.super Ljava/lang/Object;
.source "WifiManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/WifiManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ScreenOffScanSchedule"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;
    }
.end annotation


# instance fields
.field private final blacklist mMovingScanInterval:Ljava/time/Duration;

.field private final blacklist mScanIterations:I

.field private final blacklist mScanMultiplier:I

.field private final blacklist mStationaryScanInterval:Ljava/time/Duration;


# direct methods
.method private constructor blacklist <init>(Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;

    .line 2577
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2578
    invoke-static {p1}, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->-$$Nest$fgetmMovingScanInterval(Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;)Ljava/time/Duration;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;->mMovingScanInterval:Ljava/time/Duration;

    .line 2579
    invoke-static {p1}, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->-$$Nest$fgetmStationaryScanInterval(Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;)Ljava/time/Duration;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;->mStationaryScanInterval:Ljava/time/Duration;

    .line 2580
    invoke-static {p1}, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->-$$Nest$fgetmScanIterations(Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;->mScanIterations:I

    .line 2581
    invoke-static {p1}, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;->-$$Nest$fgetmScanMultiplier(Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;->mScanMultiplier:I

    .line 2582
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;Landroid/net/wifi/WifiManager-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;-><init>(Landroid/net/wifi/WifiManager$ScreenOffScanSchedule$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist getMovingScanInterval()Ljava/time/Duration;
    .registers 2

    .line 2672
    iget-object v0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;->mMovingScanInterval:Ljava/time/Duration;

    return-object v0
.end method

.method public whitelist getScanIterations()I
    .registers 2

    .line 2694
    iget v0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;->mScanIterations:I

    return v0
.end method

.method public whitelist getScanMultiplier()I
    .registers 2

    .line 2704
    iget v0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;->mScanMultiplier:I

    return v0
.end method

.method public whitelist getStationaryScanInterval()Ljava/time/Duration;
    .registers 2

    .line 2684
    iget-object v0, p0, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;->mStationaryScanInterval:Ljava/time/Duration;

    return-object v0
.end method
