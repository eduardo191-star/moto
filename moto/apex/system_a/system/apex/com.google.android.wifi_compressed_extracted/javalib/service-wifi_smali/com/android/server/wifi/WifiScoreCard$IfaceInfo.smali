.class final Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;
.super Ljava/lang/Object;
.source "WifiScoreCard.java"


# instance fields
.field public attemptingSwitch:Z

.field public disconnectionReason:I

.field public firmwareAlertTimeMs:J

.field public nonlocalDisconnection:Z

.field public polled:Z

.field public ssidCurr:Ljava/lang/String;

.field public ssidPrev:Ljava/lang/String;

.field public tsConnectionAttemptStart:J

.field public tsRoam:J

.field public validatedThisConnectionAtLeastOnce:Z


# direct methods
.method private constructor <init>()V
    .registers 5

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 218
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsConnectionAttemptStart:J

    .line 223
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsRoam:J

    const/4 v2, 0x0

    .line 228
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->polled:Z

    .line 235
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->validatedThisConnectionAtLeastOnce:Z

    .line 240
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->attemptingSwitch:Z

    .line 245
    const-string v3, ""

    iput-object v3, p0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->ssidCurr:Ljava/lang/String;

    .line 250
    iput-object v3, p0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->ssidPrev:Ljava/lang/String;

    .line 255
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->nonlocalDisconnection:Z

    .line 258
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->firmwareAlertTimeMs:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiScoreCard-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;-><init>()V

    return-void
.end method
