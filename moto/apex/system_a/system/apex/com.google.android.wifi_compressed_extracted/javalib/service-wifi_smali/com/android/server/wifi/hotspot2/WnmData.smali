.class public Lcom/android/server/wifi/hotspot2/WnmData;
.super Ljava/lang/Object;
.source "WnmData.java"


# instance fields
.field private final mBssid:J

.field private final mDelay:I

.field private final mEss:Z

.field private final mEventType:I

.field private final mMethod:I

.field private final mUrl:Ljava/lang/String;


# direct methods
.method private constructor <init>(IJLjava/lang/String;IZI)V
    .registers 8

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-wide p2, p0, Lcom/android/server/wifi/hotspot2/WnmData;->mBssid:J

    .line 59
    iput-object p4, p0, Lcom/android/server/wifi/hotspot2/WnmData;->mUrl:Ljava/lang/String;

    .line 60
    iput p5, p0, Lcom/android/server/wifi/hotspot2/WnmData;->mMethod:I

    .line 61
    iput-boolean p6, p0, Lcom/android/server/wifi/hotspot2/WnmData;->mEss:Z

    .line 62
    iput p7, p0, Lcom/android/server/wifi/hotspot2/WnmData;->mDelay:I

    .line 63
    iput p1, p0, Lcom/android/server/wifi/hotspot2/WnmData;->mEventType:I

    return-void
.end method

.method public static createDeauthImminentEvent(JLjava/lang/String;ZI)Lcom/android/server/wifi/hotspot2/WnmData;
    .registers 13

    .line 90
    new-instance v0, Lcom/android/server/wifi/hotspot2/WnmData;

    const/4 v1, 0x1

    const/4 v5, -0x1

    move-wide v2, p0

    move-object v4, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/hotspot2/WnmData;-><init>(IJLjava/lang/String;IZI)V

    return-object v0
.end method

.method public static createRemediationEvent(JLjava/lang/String;I)Lcom/android/server/wifi/hotspot2/WnmData;
    .registers 12

    .line 76
    new-instance v0, Lcom/android/server/wifi/hotspot2/WnmData;

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v1, 0x0

    move-wide v2, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/hotspot2/WnmData;-><init>(IJLjava/lang/String;IZI)V

    return-object v0
.end method

.method public static createTermsAndConditionsAccetanceRequiredEvent(JLjava/lang/String;)Lcom/android/server/wifi/hotspot2/WnmData;
    .registers 11

    .line 102
    new-instance v0, Lcom/android/server/wifi/hotspot2/WnmData;

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v1, 0x2

    const/4 v5, -0x1

    move-wide v2, p0

    move-object v4, p2

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/hotspot2/WnmData;-><init>(IJLjava/lang/String;IZI)V

    return-object v0
.end method


# virtual methods
.method public getBssid()J
    .registers 3

    .line 112
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/WnmData;->mBssid:J

    return-wide v0
.end method

.method public getDelay()I
    .registers 1

    .line 159
    iget p0, p0, Lcom/android/server/wifi/hotspot2/WnmData;->mDelay:I

    return p0
.end method

.method public getEventType()I
    .registers 1

    .line 131
    iget p0, p0, Lcom/android/server/wifi/hotspot2/WnmData;->mEventType:I

    return p0
.end method

.method public getUrl()Ljava/lang/String;
    .registers 1

    .line 121
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/WnmData;->mUrl:Ljava/lang/String;

    return-object p0
.end method

.method public isEss()Z
    .registers 1

    .line 150
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/WnmData;->mEss:Z

    return p0
.end method
