.class public Lcom/android/server/wifi/WifiMetrics$SessionData;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field private mAuthType:I

.field private mBand:I

.field public mConnectionEvent:Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;

.field public mDisconnectReason:I

.field public mFirmwareAlertReason:I

.field private mLastRoamCompleteMillis:J

.field private mSessionEndTimeMillis:J

.field public mSessionStartTimeMillis:J

.field private mSsid:Ljava/lang/String;

.field public mValidationInfo:Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAuthType(Lcom/android/server/wifi/WifiMetrics$SessionData;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mAuthType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmBand(Lcom/android/server/wifi/WifiMetrics$SessionData;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mBand:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastRoamCompleteMillis(Lcom/android/server/wifi/WifiMetrics$SessionData;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mLastRoamCompleteMillis:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionEndTimeMillis(Lcom/android/server/wifi/WifiMetrics$SessionData;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mSessionEndTimeMillis:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmSsid(Lcom/android/server/wifi/WifiMetrics$SessionData;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mSsid:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmLastRoamCompleteMillis(Lcom/android/server/wifi/WifiMetrics$SessionData;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mLastRoamCompleteMillis:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSessionEndTimeMillis(Lcom/android/server/wifi/WifiMetrics$SessionData;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mSessionEndTimeMillis:J

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;Ljava/lang/String;JII)V
    .registers 7

    .line 748
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 749
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mConnectionEvent:Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;

    .line 750
    iput-object p2, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mSsid:Ljava/lang/String;

    .line 751
    iput-wide p3, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mSessionStartTimeMillis:J

    .line 752
    iput p5, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mBand:I

    .line 753
    iput p6, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mAuthType:I

    .line 754
    iput-wide p3, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mLastRoamCompleteMillis:J

    .line 755
    new-instance p1, Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;

    invoke-direct {p1}, Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$SessionData;->mValidationInfo:Lcom/android/server/wifi/WifiMetrics$WifiValidationInfo;

    return-void
.end method
