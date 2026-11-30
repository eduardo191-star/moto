.class public Lcom/fingerprints/extension/sensortest/SensorInfo;
.super Ljava/lang/Object;
.source "SensorInfo.java"


# static fields
.field public static final COMPANION_CHIP_HARDWARE_ID:Ljava/lang/String; = "companion_chip_hardware_id"

.field public static final COMPANION_CHIP_LOT_ID:Ljava/lang/String; = "companion_chip_lot_id"

.field public static final FPC_COMPANION_DIE_HARDWARE_ID_FIELD:I = 0x1

.field public static final FPC_COMPANION_DIE_LOT_ID_FIELD:I = 0x2

.field public static final FPC_SENSOR_DIE_HARDWARE_ID_FIELD:I = 0x1

.field public static final FPC_SENSOR_DIE_LOT_ID_FIELD:I = 0x2

.field public static final FPC_SENSOR_DIE_PRODUCTION_TIMESTAMP_FIELD:I = 0x20

.field public static final FPC_SENSOR_DIE_WAFER_ID_FIELD:I = 0x4

.field public static final FPC_SENSOR_DIE_WAFER_POSITION_X_FIELD:I = 0x8

.field public static final FPC_SENSOR_DIE_WAFER_POSITION_Y_FIELD:I = 0x10

.field public static final FPC_VENDOR_HW_DATA:I = 0x1

.field public static final HARDWARE_ID:Ljava/lang/String; = "hardware_id"

.field public static final LOT_ID:Ljava/lang/String; = "lot_id"

.field public static final MAX_NUM_OTP_BIT_ERRORS_IN_BYTE:Ljava/lang/String; = "max_num_otp_bit_errors_in_byte"

.field public static final NA_FORMAT_RESULT:Ljava/lang/String; = "N/A (%s)"

.field public static final PRODUCTION_TIMESTAMP:Ljava/lang/String; = "production_timestamp"

.field public static final PRODUCT_TYPE:Ljava/lang/String; = "product_type"

.field public static final TOTAL_NUM_OTP_BIT_ERRORS:Ljava/lang/String; = "total_num_otp_bit_errors"

.field public static final VENDOR_DATA:Ljava/lang/String; = "vendor_data"

.field public static final WAFER_ID:Ljava/lang/String; = "wafer_id"

.field public static final WAFER_POSITION_X:Ljava/lang/String; = "wafer_position_x"

.field public static final WAFER_POSITION_Y:Ljava/lang/String; = "wafer_position_y"


# instance fields
.field private mCompanionChipHardwareId:I

.field private mCompanionChipHardwareIdStr:Ljava/lang/String;

.field private mCompanionChipLotId:Ljava/lang/String;

.field private mCompanionChipLotIdStr:Ljava/lang/String;

.field private mCompanionDieValidFlag:I

.field private mHardwareId:I

.field private mHardwareIdStr:Ljava/lang/String;

.field private mLogger:Lcom/fingerprints/extension/util/Logger;

.field private mLotId:Ljava/lang/String;

.field private mLotIdStr:Ljava/lang/String;

.field private mMaxNumOtpBitErrorsInByte:I

.field private mMaxNumOtpBitErrorsInByteStr:Ljava/lang/String;

.field private mParameterMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mProductType:I

.field private mProductionTimestamp:Ljava/lang/String;

.field private mProductionTimestampStr:Ljava/lang/String;

.field private mSensorDieValidFlag:I

.field private mTotalNumOtpBitErrors:I

.field private mTotalNumOtpBitErrorsStr:Ljava/lang/String;

.field private mVendorData:[B

.field private mVendorDataStr:Ljava/lang/String;

.field private mVendorHwValidFlag:I

.field private mWaferId:I

.field private mWaferIdStr:Ljava/lang/String;

.field private mWaferPositionX:I

.field private mWaferPositionXStr:Ljava/lang/String;

.field private mWaferPositionY:I

.field private mWaferPositionYStr:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 78
    return-void
.end method

.method public constructor <init>(Lcom/fingerprints/extension/stream/SensorInfoStream;)V
    .registers 8
    .param p1, "sis"    # Lcom/fingerprints/extension/stream/SensorInfoStream;

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 92
    iget v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mSensorDieValidFlag:I

    iput v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mSensorDieValidFlag:I

    .line 93
    iget v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mHardwareId:I

    iput v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mHardwareId:I

    .line 94
    iget v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mWaferId:I

    iput v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferId:I

    .line 95
    iget v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mWaferPositionX:I

    iput v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferPositionX:I

    .line 96
    iget v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mWaferPositionY:I

    iput v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferPositionY:I

    .line 97
    iget v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mCompanionDieValidFlag:I

    iput v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mCompanionDieValidFlag:I

    .line 98
    iget v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mCompanionChipHardwareId:I

    iput v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mCompanionChipHardwareId:I

    .line 99
    iget v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mVendorHwValidFlag:I

    iput v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mVendorHwValidFlag:I

    .line 100
    iget v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mTotalNumOtpBitErrors:I

    iput v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mTotalNumOtpBitErrors:I

    .line 101
    iget v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mMaxNumOtpBitErrorsInByte:I

    iput v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mMaxNumOtpBitErrorsInByte:I

    .line 102
    iget v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mProductType:I

    iput v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mProductType:I

    .line 104
    iget-object v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mSensorDieInfoLotId:Ljava/lang/String;

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mLotId:Ljava/lang/String;

    .line 105
    iget-object v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mDieInfoProductTimestamp:Ljava/lang/String;

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mProductionTimestamp:Ljava/lang/String;

    .line 106
    iget-object v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mCompanyDieInfoLotId:Ljava/lang/String;

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mCompanionChipLotId:Ljava/lang/String;

    .line 107
    iget-object v0, p1, Lcom/fingerprints/extension/stream/SensorInfoStream;->mVendorData:[B

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mVendorData:[B

    .line 109
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mSensorDieValidFlag:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mHardwareId:I

    .line 110
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 109
    const/4 v3, 0x1

    invoke-direct {p0, v0, v3, v1}, Lcom/fingerprints/extension/sensortest/SensorInfo;->parseValue(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mHardwareIdStr:Ljava/lang/String;

    .line 111
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mSensorDieValidFlag:I

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mLotId:Ljava/lang/String;

    const/4 v4, 0x2

    invoke-direct {p0, v0, v4, v1}, Lcom/fingerprints/extension/sensortest/SensorInfo;->parseValue(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mLotIdStr:Ljava/lang/String;

    .line 112
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mSensorDieValidFlag:I

    iget v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferId:I

    .line 113
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 112
    const/4 v5, 0x4

    invoke-direct {p0, v0, v5, v1}, Lcom/fingerprints/extension/sensortest/SensorInfo;->parseValue(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferIdStr:Ljava/lang/String;

    .line 114
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mSensorDieValidFlag:I

    iget v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferPositionX:I

    .line 116
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 114
    const/16 v5, 0x8

    invoke-direct {p0, v0, v5, v1}, Lcom/fingerprints/extension/sensortest/SensorInfo;->parseValue(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferPositionXStr:Ljava/lang/String;

    .line 117
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mSensorDieValidFlag:I

    iget v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferPositionY:I

    .line 119
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 117
    const/16 v5, 0x10

    invoke-direct {p0, v0, v5, v1}, Lcom/fingerprints/extension/sensortest/SensorInfo;->parseValue(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferPositionYStr:Ljava/lang/String;

    .line 120
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mSensorDieValidFlag:I

    const/16 v1, 0x20

    iget-object v5, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mProductionTimestamp:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v5}, Lcom/fingerprints/extension/sensortest/SensorInfo;->parseValue(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mProductionTimestampStr:Ljava/lang/String;

    .line 123
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mCompanionDieValidFlag:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mCompanionChipHardwareId:I

    .line 125
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 123
    invoke-direct {p0, v0, v3, v1}, Lcom/fingerprints/extension/sensortest/SensorInfo;->parseValue(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mCompanionChipHardwareIdStr:Ljava/lang/String;

    .line 127
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mCompanionDieValidFlag:I

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mCompanionChipLotId:Ljava/lang/String;

    invoke-direct {p0, v0, v4, v1}, Lcom/fingerprints/extension/sensortest/SensorInfo;->parseValue(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mCompanionChipLotIdStr:Ljava/lang/String;

    .line 130
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mVendorHwValidFlag:I

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mVendorData:[B

    .line 131
    invoke-static {v1}, Lcom/fingerprints/extension/sensortest/SensorInfo;->toHexString([B)Ljava/lang/String;

    move-result-object v1

    .line 130
    invoke-direct {p0, v0, v3, v1}, Lcom/fingerprints/extension/sensortest/SensorInfo;->parseValue(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mVendorDataStr:Ljava/lang/String;

    .line 132
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mTotalNumOtpBitErrors:I

    const/4 v1, 0x0

    if-ltz v0, :cond_f4

    move v2, v3

    goto :goto_f5

    :cond_f4
    move v2, v1

    .line 133
    :goto_f5
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 132
    invoke-direct {p0, v2, v0}, Lcom/fingerprints/extension/sensortest/SensorInfo;->parseValue(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mTotalNumOtpBitErrorsStr:Ljava/lang/String;

    .line 134
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mTotalNumOtpBitErrors:I

    if-ltz v0, :cond_104

    goto :goto_105

    :cond_104
    move v3, v1

    :goto_105
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mMaxNumOtpBitErrorsInByte:I

    .line 135
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 134
    invoke-direct {p0, v3, v0}, Lcom/fingerprints/extension/sensortest/SensorInfo;->parseValue(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mMaxNumOtpBitErrorsInByteStr:Ljava/lang/String;

    .line 136
    return-void
.end method

.method private extractSubBitValue(III)I
    .registers 7
    .param p1, "l"    # I
    .param p2, "nrBits"    # I
    .param p3, "offset"    # I

    .line 230
    ushr-int v0, p1, p3

    .line 231
    .local v0, "rightShifted":I
    const/4 v1, 0x1

    shl-int v2, v1, p2

    sub-int/2addr v2, v1

    .line 232
    .local v2, "mask":I
    and-int v1, v0, v2

    return v1
.end method

.method private isFieldSet(II)Z
    .registers 4
    .param p1, "bitField"    # I
    .param p2, "mask"    # I

    .line 236
    and-int v0, p1, p2

    if-lez v0, :cond_6

    .line 237
    const/4 v0, 0x1

    return v0

    .line 240
    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method private parseValue(IILjava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "bitField"    # I
    .param p2, "mask"    # I
    .param p3, "value"    # Ljava/lang/String;

    .line 252
    invoke-direct {p0, p1, p2}, Lcom/fingerprints/extension/sensortest/SensorInfo;->isFieldSet(II)Z

    move-result v0

    invoke-direct {p0, v0, p3}, Lcom/fingerprints/extension/sensortest/SensorInfo;->parseValue(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private parseValue(ZLjava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "valueAvailable"    # Z
    .param p2, "value"    # Ljava/lang/String;

    .line 244
    if-nez p1, :cond_d

    .line 245
    const-string v0, "N/A (%s)"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 248
    :cond_d
    return-object p2
.end method

.method private static toHexString([B)Ljava/lang/String;
    .registers 5
    .param p0, "data"    # [B

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 82
    .local v0, "hexString":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    array-length v2, p0

    if-ge v1, v2, :cond_28

    .line 83
    if-lez v1, :cond_10

    .line 84
    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    :cond_10
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%02X"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 88
    .end local v1    # "i":I
    :cond_28
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public getDeviceId()I
    .registers 3

    .line 194
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mHardwareId:I

    const/16 v1, 0x8

    invoke-direct {p0, v0, v1, v1}, Lcom/fingerprints/extension/sensortest/SensorInfo;->extractSubBitValue(III)I

    move-result v0

    return v0
.end method

.method public getDeviceIdHex()Ljava/lang/String;
    .registers 2

    .line 214
    invoke-virtual {p0}, Lcom/fingerprints/extension/sensortest/SensorInfo;->getDeviceId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHardwareId()I
    .registers 2

    .line 190
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mHardwareId:I

    return v0
.end method

.method public getHardwareIdHex()Ljava/lang/String;
    .registers 2

    .line 210
    invoke-virtual {p0}, Lcom/fingerprints/extension/sensortest/SensorInfo;->getHardwareId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getParameterMap()Ljava/util/HashMap;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    if-nez v0, :cond_79

    .line 172
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    .line 173
    const-string v1, "hardware_id"

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mHardwareIdStr:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    const-string v1, "lot_id"

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mLotIdStr:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    const-string v1, "wafer_id"

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferIdStr:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    const-string v1, "wafer_position_x"

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferPositionXStr:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    const-string v1, "wafer_position_y"

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferPositionYStr:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    const-string v1, "production_timestamp"

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mProductionTimestampStr:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    const-string v1, "companion_chip_hardware_id"

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mCompanionChipHardwareIdStr:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    const-string v1, "companion_chip_lot_id"

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mCompanionChipLotIdStr:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    const-string v1, "vendor_data"

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mVendorDataStr:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    const-string v1, "total_num_otp_bit_errors"

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mTotalNumOtpBitErrorsStr:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    const-string v1, "max_num_otp_bit_errors_in_byte"

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mMaxNumOtpBitErrorsInByteStr:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    iget v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mProductType:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "product_type"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    :cond_79
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mParameterMap:Ljava/util/HashMap;

    return-object v0
.end method

.method public getProductType()I
    .registers 2

    .line 206
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mProductType:I

    return v0
.end method

.method public getProductTypeString()Ljava/lang/String;
    .registers 2

    .line 226
    invoke-virtual {p0}, Lcom/fingerprints/extension/sensortest/SensorInfo;->getProductType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRevision()I
    .registers 4

    .line 202
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mHardwareId:I

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/fingerprints/extension/sensortest/SensorInfo;->extractSubBitValue(III)I

    move-result v0

    return v0
.end method

.method public getRevisionHex()Ljava/lang/String;
    .registers 2

    .line 222
    invoke-virtual {p0}, Lcom/fingerprints/extension/sensortest/SensorInfo;->getRevision()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVarId()I
    .registers 3

    .line 198
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mHardwareId:I

    const/4 v1, 0x4

    invoke-direct {p0, v0, v1, v1}, Lcom/fingerprints/extension/sensortest/SensorInfo;->extractSubBitValue(III)I

    move-result v0

    return v0
.end method

.method public getVarIdHex()Ljava/lang/String;
    .registers 2

    .line 218
    invoke-virtual {p0}, Lcom/fingerprints/extension/sensortest/SensorInfo;->getVarId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public print()V
    .registers 4

    .line 167
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SensorInfo"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/fingerprints/extension/sensortest/SensorInfo;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->i(Ljava/lang/String;)V

    .line 168
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 140
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "\nHardwareId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mHardwareIdStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    const-string v1, "\nLotId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mLotIdStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    const-string v1, "\nWaferId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferIdStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    const-string v1, "\nWaferPositionX: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferPositionXStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    const-string v1, "\nWaferPositionY: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mWaferPositionYStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    const-string v1, "\nProductionTimestamp: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mProductionTimestampStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    const-string v1, "\nCompanionChipHardwareId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mCompanionChipHardwareIdStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    const-string v1, "\nCompanionChipLotId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mCompanionChipLotIdStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    const-string v1, "\nVendorData: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mVendorDataStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    const-string v1, "\nTotalNumOtpBitErrors: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mTotalNumOtpBitErrorsStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    const-string v1, "\nMaxNumOtpBitErrorsInByte: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mMaxNumOtpBitErrorsInByteStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\nProductType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/sensortest/SensorInfo;->mProductType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
