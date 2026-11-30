.class Lcom/mediatek/internal/telephony/cat/MtkProvideLocalInformationResponseData;
.super Lcom/android/internal/telephony/cat/ResponseData;
.source "MtkResponseData.java"


# instance fields
.field private blacklist mBatteryState:I


# direct methods
.method public constructor blacklist <init>(I)V
    .registers 2
    .param p1, "batteryState"    # I

    .line 53
    invoke-direct {p0}, Lcom/android/internal/telephony/cat/ResponseData;-><init>()V

    .line 54
    iput p1, p0, Lcom/mediatek/internal/telephony/cat/MtkProvideLocalInformationResponseData;->mBatteryState:I

    .line 55
    return-void
.end method


# virtual methods
.method public blacklist format(Ljava/io/ByteArrayOutputStream;)V
    .registers 4
    .param p1, "buf"    # Ljava/io/ByteArrayOutputStream;

    .line 59
    sget-object v0, Lcom/android/internal/telephony/cat/ComprehensionTlvTag;->BATTERY_STATE:Lcom/android/internal/telephony/cat/ComprehensionTlvTag;

    invoke-virtual {v0}, Lcom/android/internal/telephony/cat/ComprehensionTlvTag;->value()I

    move-result v0

    or-int/lit16 v0, v0, 0x80

    .line 60
    .local v0, "tag":I
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 61
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 62
    iget v1, p0, Lcom/mediatek/internal/telephony/cat/MtkProvideLocalInformationResponseData;->mBatteryState:I

    invoke-virtual {p1, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 63
    return-void
.end method
