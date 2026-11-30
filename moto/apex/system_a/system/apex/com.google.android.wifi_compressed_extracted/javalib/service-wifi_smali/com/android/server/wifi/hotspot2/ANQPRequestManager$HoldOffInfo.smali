.class Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;
.super Ljava/lang/Object;
.source "ANQPRequestManager.java"


# instance fields
.field public holdOffCount:I

.field public holdOffExpirationTime:J


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hotspot2/ANQPRequestManager;)V
    .registers 2

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hotspot2/ANQPRequestManager;Lcom/android/server/wifi/hotspot2/ANQPRequestManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$HoldOffInfo;-><init>(Lcom/android/server/wifi/hotspot2/ANQPRequestManager;)V

    return-void
.end method
