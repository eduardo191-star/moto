.class public Lcom/android/server/wifi/hotspot2/IconEvent;
.super Ljava/lang/Object;
.source "IconEvent.java"


# instance fields
.field private final mBSSID:J

.field private final mData:[B

.field private final mFileName:Ljava/lang/String;

.field private final mSize:I


# direct methods
.method public constructor <init>(JLjava/lang/String;I[B)V
    .registers 6

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-wide p1, p0, Lcom/android/server/wifi/hotspot2/IconEvent;->mBSSID:J

    .line 11
    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/IconEvent;->mFileName:Ljava/lang/String;

    .line 12
    iput p4, p0, Lcom/android/server/wifi/hotspot2/IconEvent;->mSize:I

    .line 13
    iput-object p5, p0, Lcom/android/server/wifi/hotspot2/IconEvent;->mData:[B

    return-void
.end method


# virtual methods
.method public getBSSID()J
    .registers 3

    .line 17
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/IconEvent;->mBSSID:J

    return-wide v0
.end method

.method public getData()[B
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/IconEvent;->mData:[B

    return-object p0
.end method

.method public getFileName()Ljava/lang/String;
    .registers 1

    .line 21
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/IconEvent;->mFileName:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IconEvent: BSSID="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/wifi/hotspot2/IconEvent;->mBSSID:J

    .line 35
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%012x"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", fileName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/IconEvent;->mFileName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/hotspot2/IconEvent;->mSize:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
