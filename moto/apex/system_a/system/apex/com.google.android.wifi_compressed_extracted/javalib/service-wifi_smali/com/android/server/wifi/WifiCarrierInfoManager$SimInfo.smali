.class public Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;
.super Ljava/lang/Object;
.source "WifiCarrierInfoManager.java"


# instance fields
.field public final carrierIdFromSimMccMnc:I

.field public final imsi:Ljava/lang/String;

.field public final mccMnc:Ljava/lang/String;

.field public final simCarrierId:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;II)V
    .registers 5

    .line 263
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 264
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->imsi:Ljava/lang/String;

    .line 265
    iput-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->mccMnc:Ljava/lang/String;

    .line 266
    iput p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->carrierIdFromSimMccMnc:I

    .line 267
    iput p4, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->simCarrierId:I

    return-void
.end method


# virtual methods
.method public getCarrierType()I
    .registers 2

    .line 274
    iget v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->carrierIdFromSimMccMnc:I

    iget p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->simCarrierId:I

    if-ne v0, p0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 281
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SimInfo[ IMSI="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 282
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->imsi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", MCCMNC="

    .line 283
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->mccMnc:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", carrierIdFromSimMccMnc="

    .line 284
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->carrierIdFromSimMccMnc:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", simCarrierId="

    .line 285
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->simCarrierId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " ]"

    .line 286
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
