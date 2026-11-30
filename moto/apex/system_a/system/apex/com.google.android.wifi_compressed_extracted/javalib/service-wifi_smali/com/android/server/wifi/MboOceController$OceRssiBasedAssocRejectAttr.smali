.class public Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;
.super Ljava/lang/Object;
.source "MboOceController.java"


# instance fields
.field public mDeltaRssi:I

.field public mRetryDelayS:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 184
    iput p1, p0, Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;->mDeltaRssi:I

    .line 185
    iput p2, p0, Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;->mRetryDelayS:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OceRssiBasedAssocRejectAttr Delta Rssi="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;->mDeltaRssi:I

    .line 191
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Retry Delay="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;->mRetryDelayS:I

    .line 192
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
