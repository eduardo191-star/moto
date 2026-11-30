.class public Lcom/mediatek/internal/telephony/rsu/RsuResponseData;
.super Ljava/lang/Object;
.source "RsuResponseData.java"


# instance fields
.field public blacklist data:Ljava/lang/String;

.field public blacklist errCode:I

.field public blacklist opId:I

.field public blacklist requestId:I

.field public blacklist reserveInt1:I

.field public blacklist reserveInt2:I

.field public blacklist reserveString1:Ljava/lang/String;

.field public blacklist status:I

.field public blacklist time:J

.field public blacklist version:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 4

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->opId:I

    .line 45
    iput v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->requestId:I

    .line 46
    iput v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->errCode:I

    .line 48
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->time:J

    .line 49
    iput v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->version:I

    .line 50
    iput v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->status:I

    .line 51
    iput v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->reserveInt1:I

    .line 52
    iput v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->reserveInt2:I

    return-void
.end method
