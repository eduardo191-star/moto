.class Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;
.super Ljava/lang/Object;
.source "ANQPRequestManager.java"


# instance fields
.field public final mAnqpNetworkKey:Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

.field public final mBssid:J

.field public final mHsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

.field public final mRcOIs:Z


# direct methods
.method constructor <init>(JZLcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;)V
    .registers 6

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-wide p1, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;->mBssid:J

    .line 117
    iput-object p5, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;->mAnqpNetworkKey:Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

    .line 118
    iput-boolean p3, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;->mRcOIs:Z

    .line 119
    iput-object p4, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$AnqpRequest;->mHsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    return-void
.end method
