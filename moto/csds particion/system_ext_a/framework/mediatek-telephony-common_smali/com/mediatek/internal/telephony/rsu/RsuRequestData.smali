.class public Lcom/mediatek/internal/telephony/rsu/RsuRequestData;
.super Ljava/lang/Object;
.source "RsuRequestData.java"


# instance fields
.field public blacklist data:Ljava/lang/String;

.field public blacklist opId:I

.field public blacklist requestId:I

.field public blacklist requestType:I

.field public blacklist reserveInt1:I

.field public blacklist reserveInt2:I

.field public blacklist reserveString1:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->opId:I

    .line 45
    iput v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->requestId:I

    .line 46
    iput v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->requestType:I

    .line 48
    iput v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->reserveInt1:I

    .line 49
    iput v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->reserveInt2:I

    return-void
.end method
