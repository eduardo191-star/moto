.class Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;
.super Ljava/lang/Object;
.source "MtkSignalStrengthController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkSignalStrengthController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ReqData"
.end annotation


# instance fields
.field private blacklist phoneId:I

.field private blacklist subId:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetphoneId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->phoneId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetsubId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->subId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputphoneId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->phoneId:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputsubId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->subId:I

    return-void
.end method

.method public constructor blacklist <init>(II)V
    .registers 3
    .param p1, "pId"    # I
    .param p2, "sId"    # I

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput p1, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->phoneId:I

    .line 62
    iput p2, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->subId:I

    .line 63
    return-void
.end method
