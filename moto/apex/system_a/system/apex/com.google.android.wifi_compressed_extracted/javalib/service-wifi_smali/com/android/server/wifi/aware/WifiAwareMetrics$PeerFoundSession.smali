.class Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;
.super Ljava/lang/Object;
.source "WifiAwareMetrics.java"


# instance fields
.field mFromDiscoveryLatencyMs:J

.field mFromPubSubLatencyMs:J

.field mHasEverScreenOff:Z

.field mIs5gAwareSupported:Z

.field mIsStaConnected:Z

.field mPeerFoundResult:I

.field mPubSubStartTime:J

.field mRangingIndication:I

.field mRole:I

.field mStaFrequency:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/aware/WifiAwareMetrics-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;-><init>()V

    return-void
.end method
