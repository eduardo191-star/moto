.class public final Landroid/ranging/uwb/DlTdoaRangingParams;
.super Ljava/lang/Object;
.source "DlTdoaRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/uwb/DlTdoaRangingParams$Builder;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/uwb/DlTdoaRangingParams;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist FIRA_OOB_UWB_CONFIGURATION_HEADER_LENGTH:I = 0x2

.field private static final blacklist FIRA_OOB_WIFI_OUI_0:I = 0x5a

.field private static final blacklist FIRA_OOB_WIFI_OUI_1:I = 0x18

.field private static final blacklist FIRA_OOB_WIFI_OUI_2:I = 0xff

.field private static final blacklist FIRA_OOB_WIFI_VSE_ID:I = 0xdd

.field private static final blacklist FIRA_OOB_WIFI_VSE_MINIMUM_TOTAL_LENGTH:I = 0x6

.field private static final blacklist FIRA_SUB_ELEMENT_TYPE_UWB_CONFIG:I = 0x5

.field private static final blacklist FIRA_UWB_PROFILE_ID:I = 0x2

.field private static final blacklist RSTU_PER_MS:I = 0x4b0

.field private static final blacklist TAG_CHANNEL_NUMBER:I = 0x4

.field private static final blacklist TAG_DEVICE_MAC_ADDRESS:I = 0x6

.field private static final blacklist TAG_PREAMBLE_CODE_INDEX:I = 0x14

.field private static final blacklist TAG_RANGING_DURATION:I = 0x9

.field private static final blacklist TAG_SESSION_ID:I = 0x9f

.field private static final blacklist TAG_SLOTS_PER_RR:I = 0x1b

.field private static final blacklist TAG_SLOT_DURATION:I = 0x8

.field private static final blacklist TAG_STATIC_STS_IV:I = 0x28

.field private static final blacklist TAG_VENDOR_ID:I = 0x27


# instance fields
.field private final blacklist mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

.field private final blacklist mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

.field private final blacklist mRangingIntervalMs:I

.field private final blacklist mRangingRoundIndexes:[B

.field private final blacklist mSessionId:I

.field private final blacklist mSessionKeyInfo:[B

.field private final blacklist mSlotDuration:I

.field private final blacklist mSlotsPerRangingRound:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 96
    new-instance v0, Landroid/ranging/uwb/DlTdoaRangingParams$1;

    invoke-direct {v0}, Landroid/ranging/uwb/DlTdoaRangingParams$1;-><init>()V

    sput-object v0, Landroid/ranging/uwb/DlTdoaRangingParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    .line 85
    const-class v0, Landroid/ranging/uwb/UwbAddress;

    .line 86
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/UwbAddress;

    .line 85
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/UwbAddress;

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    .line 88
    const-class v0, Landroid/ranging/uwb/UwbComplexChannel;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/uwb/UwbComplexChannel;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/UwbComplexChannel;

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    .line 94
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/ranging/uwb/DlTdoaRangingParams-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/uwb/DlTdoaRangingParams;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/ranging/uwb/DlTdoaRangingParams$Builder;

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    invoke-static {p1}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->-$$Nest$fgetmSessionId(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    .line 74
    invoke-static {p1}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->-$$Nest$fgetmDeviceAddress(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)Landroid/ranging/uwb/UwbAddress;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    .line 75
    invoke-static {p1}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->-$$Nest$fgetmSessionKeyInfo(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    .line 76
    invoke-static {p1}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->-$$Nest$fgetmComplexChannel(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    .line 77
    invoke-static {p1}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->-$$Nest$fgetmRangingIntervalMs(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    .line 78
    invoke-static {p1}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->-$$Nest$fgetmSlotDuration(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    .line 79
    invoke-static {p1}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->-$$Nest$fgetmSlotsPerRangingRound(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    .line 80
    invoke-static {p1}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->-$$Nest$fgetmRangingRoundIndexes(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    .line 81
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;Landroid/ranging/uwb/DlTdoaRangingParams-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/uwb/DlTdoaRangingParams;-><init>(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)V

    return-void
.end method

.method public static blacklist createFromFiraConfigPacket([B[B)Landroid/ranging/uwb/DlTdoaRangingParams;
    .registers 28
    .param p0, "config"    # [B
    .param p1, "rangingRoundIndexes"    # [B

    .line 124
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    array-length v2, v0

    const/4 v3, 0x6

    if-lt v2, v3, :cond_27d

    .line 130
    const/4 v2, 0x1

    aget-byte v4, v0, v2

    const/16 v5, 0xff

    and-int/2addr v4, v5

    .line 131
    .local v4, "vseLength":I
    add-int/lit8 v6, v4, 0x2

    .line 132
    .local v6, "totalLength":I
    if-lt v6, v3, :cond_275

    .line 135
    array-length v7, v0

    if-lt v7, v6, :cond_26d

    .line 138
    const/4 v7, 0x0

    aget-byte v8, v0, v7

    and-int/2addr v8, v5

    const/16 v9, 0xdd

    if-ne v8, v9, :cond_265

    const/4 v8, 0x2

    aget-byte v9, v0, v8

    and-int/2addr v9, v5

    const/16 v10, 0x5a

    if-ne v9, v10, :cond_265

    const/4 v9, 0x3

    aget-byte v9, v0, v9

    and-int/2addr v9, v5

    const/16 v10, 0x18

    if-ne v9, v10, :cond_265

    const/4 v9, 0x4

    aget-byte v10, v0, v9

    and-int/2addr v10, v5

    if-ne v10, v5, :cond_265

    .line 144
    const/4 v10, 0x5

    aget-byte v11, v0, v10

    and-int/lit16 v11, v11, 0xf0

    shr-int/2addr v11, v9

    if-ne v11, v10, :cond_25d

    .line 149
    aget-byte v10, v0, v10

    const/16 v11, 0xf

    and-int/2addr v10, v11

    .line 150
    .local v10, "subElementLength":I
    const/4 v12, 0x6

    .line 151
    .local v12, "subElementDataOffset":I
    if-ne v10, v11, :cond_5b

    .line 153
    move v11, v12

    .line 154
    .local v11, "lengthExtensionOffset":I
    add-int/lit8 v13, v11, 0x1

    .end local v11    # "lengthExtensionOffset":I
    .local v13, "lengthExtensionOffset":I
    aget-byte v11, v0, v11

    and-int/2addr v11, v5

    .line 155
    .local v11, "lengthExtension":I
    :goto_4c
    if-ne v11, v5, :cond_59

    if-ge v13, v6, :cond_59

    .line 156
    add-int/2addr v10, v11

    .line 157
    add-int/lit8 v14, v13, 0x1

    .end local v13    # "lengthExtensionOffset":I
    .local v14, "lengthExtensionOffset":I
    aget-byte v13, v0, v13

    and-int/lit16 v11, v13, 0xff

    move v13, v14

    goto :goto_4c

    .line 159
    .end local v14    # "lengthExtensionOffset":I
    .restart local v13    # "lengthExtensionOffset":I
    :cond_59
    add-int/2addr v10, v11

    .line 161
    move v12, v13

    .line 163
    .end local v11    # "lengthExtension":I
    .end local v13    # "lengthExtensionOffset":I
    :cond_5b
    add-int v11, v12, v10

    if-gt v11, v6, :cond_255

    .line 167
    if-lt v10, v8, :cond_24d

    .line 170
    aget-byte v11, v0, v12

    and-int/2addr v11, v5

    if-ne v11, v8, :cond_245

    .line 175
    const/4 v11, 0x0

    .line 178
    .local v11, "sessionId":Ljava/lang/Integer;
    const/4 v13, 0x0

    .line 179
    .local v13, "channelNumber":Ljava/lang/Short;
    const/4 v14, 0x0

    .line 180
    .local v14, "deviceMacAddress":[B
    const/4 v15, 0x0

    .line 181
    .local v15, "slotDuration":Ljava/lang/Integer;
    const/16 v16, 0x0

    .line 182
    .local v16, "rangingDuration":Ljava/lang/Long;
    const/16 v17, 0x0

    .line 183
    .local v17, "preambleCodeIndex":Ljava/lang/Short;
    const/16 v18, 0x0

    .line 184
    .local v18, "slotsPerRangingRound":Ljava/lang/Short;
    const/16 v19, 0x0

    .line 185
    .local v19, "vendorId":[B
    const/16 v20, 0x0

    .line 187
    .local v20, "staticStsIv":[B
    add-int/lit8 v21, v12, 0x2

    move-object/from16 v7, v19

    move-object/from16 v22, v20

    .line 188
    .end local v19    # "vendorId":[B
    .end local v20    # "staticStsIv":[B
    .local v7, "vendorId":[B
    .local v21, "offset":I
    .local v22, "staticStsIv":[B
    :goto_7a
    add-int/lit8 v2, v21, 0x1

    if-ge v2, v6, :cond_1bb

    .line 189
    add-int/lit8 v2, v21, 0x1

    .end local v21    # "offset":I
    .local v2, "offset":I
    aget-byte v8, v0, v21

    and-int/2addr v8, v5

    .line 190
    .local v8, "tag":I
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "offset":I
    .local v3, "offset":I
    aget-byte v2, v0, v2

    and-int/2addr v2, v5

    .line 192
    .local v2, "length":I
    add-int v5, v3, v2

    if-gt v5, v6, :cond_1b3

    .line 198
    invoke-static {v0, v3, v2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v5

    sget-object v9, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 201
    .local v5, "buffer":Ljava/nio/ByteBuffer;
    sparse-switch v8, :sswitch_data_286

    move/from16 v23, v10

    const/16 v0, 0xff

    const/4 v9, 0x2

    .end local v10    # "subElementLength":I
    .local v23, "subElementLength":I
    goto/16 :goto_1a5

    .line 257
    .end local v23    # "subElementLength":I
    .restart local v10    # "subElementLength":I
    :sswitch_a0
    const/4 v9, 0x4

    if-ne v2, v9, :cond_b3

    .line 260
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 261
    .end local v11    # "sessionId":Ljava/lang/Integer;
    .local v9, "sessionId":Ljava/lang/Integer;
    move-object v11, v9

    move/from16 v23, v10

    const/16 v0, 0xff

    const/4 v9, 0x2

    goto/16 :goto_1a5

    .line 258
    .end local v9    # "sessionId":Ljava/lang/Integer;
    .restart local v11    # "sessionId":Ljava/lang/Integer;
    :cond_b3
    new-instance v9, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid length for SESSION_ID."

    invoke-direct {v9, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v9

    .line 250
    :sswitch_bb
    const/4 v0, 0x6

    if-ne v2, v0, :cond_cc

    .line 253
    new-array v9, v2, [B

    .line 254
    .end local v22    # "staticStsIv":[B
    .local v9, "staticStsIv":[B
    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 255
    move-object/from16 v22, v9

    move/from16 v23, v10

    const/16 v0, 0xff

    const/4 v9, 0x2

    goto/16 :goto_1a5

    .line 251
    .end local v9    # "staticStsIv":[B
    .restart local v22    # "staticStsIv":[B
    :cond_cc
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v9, "Invalid length for STATIC_STS_IV."

    invoke-direct {v0, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 243
    :sswitch_d4
    const/4 v0, 0x6

    const/4 v9, 0x2

    if-ne v2, v9, :cond_e4

    .line 246
    new-array v7, v2, [B

    .line 247
    invoke-virtual {v5, v7}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 248
    move/from16 v23, v10

    const/16 v0, 0xff

    const/4 v9, 0x2

    goto/16 :goto_1a5

    .line 244
    :cond_e4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v9, "Invalid length for VENDOR_ID."

    invoke-direct {v0, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 237
    :sswitch_ec
    const/4 v0, 0x6

    const/4 v9, 0x1

    if-ne v2, v9, :cond_105

    .line 240
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->get()B

    move-result v9

    const/16 v0, 0xff

    and-int/2addr v9, v0

    int-to-short v0, v9

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    .line 241
    .end local v18    # "slotsPerRangingRound":Ljava/lang/Short;
    .local v0, "slotsPerRangingRound":Ljava/lang/Short;
    move-object/from16 v18, v0

    move/from16 v23, v10

    const/16 v0, 0xff

    const/4 v9, 0x2

    goto/16 :goto_1a5

    .line 238
    .end local v0    # "slotsPerRangingRound":Ljava/lang/Short;
    .restart local v18    # "slotsPerRangingRound":Ljava/lang/Short;
    :cond_105
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v9, "Invalid length for SLOTS_PER_RR."

    invoke-direct {v0, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 230
    :sswitch_10d
    const/4 v9, 0x1

    if-ne v2, v9, :cond_125

    .line 234
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/16 v9, 0xff

    and-int/2addr v0, v9

    int-to-short v0, v0

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    .line 235
    .end local v17    # "preambleCodeIndex":Ljava/lang/Short;
    .local v0, "preambleCodeIndex":Ljava/lang/Short;
    move-object/from16 v17, v0

    move/from16 v23, v10

    const/16 v0, 0xff

    const/4 v9, 0x2

    goto/16 :goto_1a5

    .line 231
    .end local v0    # "preambleCodeIndex":Ljava/lang/Short;
    .restart local v17    # "preambleCodeIndex":Ljava/lang/Short;
    :cond_125
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v9, "Invalid length for PREAMBLE_CODE_INDEX."

    invoke-direct {v0, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 224
    :sswitch_12d
    const/4 v9, 0x4

    if-ne v2, v9, :cond_148

    .line 227
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    move/from16 v23, v10

    .end local v10    # "subElementLength":I
    .restart local v23    # "subElementLength":I
    int-to-long v9, v0

    const-wide v24, 0xffffffffL

    and-long v9, v9, v24

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 228
    .end local v16    # "rangingDuration":Ljava/lang/Long;
    .local v0, "rangingDuration":Ljava/lang/Long;
    move-object/from16 v16, v0

    const/16 v0, 0xff

    const/4 v9, 0x2

    goto :goto_1a5

    .line 225
    .end local v0    # "rangingDuration":Ljava/lang/Long;
    .end local v23    # "subElementLength":I
    .restart local v10    # "subElementLength":I
    .restart local v16    # "rangingDuration":Ljava/lang/Long;
    :cond_148
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v9, "Invalid length for RANGING_DURATION."

    invoke-direct {v0, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 218
    :sswitch_150
    move/from16 v23, v10

    .end local v10    # "subElementLength":I
    .restart local v23    # "subElementLength":I
    const/4 v9, 0x2

    if-ne v2, v9, :cond_166

    .line 221
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const v9, 0xffff

    and-int/2addr v0, v9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 222
    .end local v15    # "slotDuration":Ljava/lang/Integer;
    .local v0, "slotDuration":Ljava/lang/Integer;
    move-object v15, v0

    const/16 v0, 0xff

    const/4 v9, 0x2

    goto :goto_1a5

    .line 219
    .end local v0    # "slotDuration":Ljava/lang/Integer;
    .restart local v15    # "slotDuration":Ljava/lang/Integer;
    :cond_166
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v9, "Invalid length for SLOT_DURATION."

    invoke-direct {v0, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 209
    .end local v23    # "subElementLength":I
    .restart local v10    # "subElementLength":I
    :sswitch_16e
    move/from16 v23, v10

    .end local v10    # "subElementLength":I
    .restart local v23    # "subElementLength":I
    const/4 v9, 0x2

    if-eq v2, v9, :cond_180

    const/16 v0, 0x8

    if-ne v2, v0, :cond_178

    goto :goto_180

    .line 211
    :cond_178
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v9, "Invalid length for DEVICE_MAC_ADDRESS."

    invoke-direct {v0, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 214
    :cond_180
    :goto_180
    new-array v0, v2, [B

    .line 215
    .end local v14    # "deviceMacAddress":[B
    .local v0, "deviceMacAddress":[B
    invoke-virtual {v5, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 216
    move-object v14, v0

    const/16 v0, 0xff

    goto :goto_1a5

    .line 203
    .end local v0    # "deviceMacAddress":[B
    .end local v23    # "subElementLength":I
    .restart local v10    # "subElementLength":I
    .restart local v14    # "deviceMacAddress":[B
    :sswitch_189
    move/from16 v23, v10

    const/4 v9, 0x2

    .end local v10    # "subElementLength":I
    .restart local v23    # "subElementLength":I
    const/4 v0, 0x1

    if-ne v2, v0, :cond_19d

    .line 206
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    const/16 v0, 0xff

    and-int/2addr v10, v0

    int-to-short v10, v10

    invoke-static {v10}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v10

    .line 207
    .end local v13    # "channelNumber":Ljava/lang/Short;
    .local v10, "channelNumber":Ljava/lang/Short;
    move-object v13, v10

    goto :goto_1a5

    .line 204
    .end local v10    # "channelNumber":Ljava/lang/Short;
    .restart local v13    # "channelNumber":Ljava/lang/Short;
    :cond_19d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v9, "Invalid length for CHANNEL_NUMBER."

    invoke-direct {v0, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 267
    :goto_1a5
    add-int/2addr v2, v3

    .line 268
    .end local v3    # "offset":I
    .end local v5    # "buffer":Ljava/nio/ByteBuffer;
    .end local v8    # "tag":I
    .local v2, "offset":I
    move v5, v0

    move/from16 v21, v2

    move v8, v9

    move/from16 v10, v23

    const/4 v2, 0x1

    const/4 v3, 0x6

    const/4 v9, 0x4

    move-object/from16 v0, p0

    goto/16 :goto_7a

    .line 193
    .end local v23    # "subElementLength":I
    .local v2, "length":I
    .restart local v3    # "offset":I
    .restart local v8    # "tag":I
    .local v10, "subElementLength":I
    :cond_1b3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v5, "Not enough bytes for UWB Configuration Parameter List content."

    invoke-direct {v0, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 270
    .end local v2    # "length":I
    .end local v3    # "offset":I
    .end local v8    # "tag":I
    .restart local v21    # "offset":I
    :cond_1bb
    move/from16 v23, v10

    .end local v10    # "subElementLength":I
    .restart local v23    # "subElementLength":I
    if-eqz v11, :cond_23d

    .line 275
    new-instance v0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {v0, v2}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;-><init>(I)V

    .line 277
    .local v0, "builder":Landroid/ranging/uwb/DlTdoaRangingParams$Builder;
    if-nez v13, :cond_1cc

    if-eqz v17, :cond_1f2

    .line 278
    :cond_1cc
    if-nez v13, :cond_1d1

    .line 279
    const/16 v2, 0x9

    goto :goto_1d5

    :cond_1d1
    invoke-virtual {v13}, Ljava/lang/Short;->shortValue()S

    move-result v2

    .line 280
    .local v2, "channel":I
    :goto_1d5
    if-nez v17, :cond_1da

    .line 281
    const/16 v3, 0xa

    goto :goto_1de

    :cond_1da
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Short;->shortValue()S

    move-result v3

    .line 282
    .local v3, "preambleIndex":I
    :goto_1de
    new-instance v5, Landroid/ranging/uwb/UwbComplexChannel$Builder;

    invoke-direct {v5}, Landroid/ranging/uwb/UwbComplexChannel$Builder;-><init>()V

    .line 283
    invoke-virtual {v5, v2}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->setChannel(I)Landroid/ranging/uwb/UwbComplexChannel$Builder;

    move-result-object v5

    .line 284
    invoke-virtual {v5, v3}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->setPreambleIndex(I)Landroid/ranging/uwb/UwbComplexChannel$Builder;

    move-result-object v5

    .line 285
    invoke-virtual {v5}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->build()Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object v5

    .line 282
    invoke-virtual {v0, v5}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->setComplexChannel(Landroid/ranging/uwb/UwbComplexChannel;)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;

    .line 288
    .end local v2    # "channel":I
    .end local v3    # "preambleIndex":I
    :cond_1f2
    if-eqz v14, :cond_1fb

    .line 289
    invoke-static {v14}, Landroid/ranging/uwb/UwbAddress;->fromBytes([B)Landroid/ranging/uwb/UwbAddress;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->setDeviceAddress(Landroid/ranging/uwb/UwbAddress;)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;

    .line 292
    :cond_1fb
    if-eqz v15, :cond_206

    .line 293
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v2

    div-int/lit16 v2, v2, 0x4b0

    invoke-virtual {v0, v2}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->setSlotDuration(I)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;

    .line 296
    :cond_206
    if-eqz v16, :cond_20f

    .line 297
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Long;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->setRangingIntervalMillis(I)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;

    .line 300
    :cond_20f
    if-eqz v18, :cond_218

    .line 301
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Short;->shortValue()S

    move-result v2

    invoke-virtual {v0, v2}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->setSlotsPerRangingRound(I)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;

    .line 304
    :cond_218
    if-eqz v7, :cond_231

    move-object/from16 v2, v22

    .end local v22    # "staticStsIv":[B
    .local v2, "staticStsIv":[B
    if-eqz v2, :cond_233

    .line 305
    array-length v3, v7

    array-length v5, v2

    add-int/2addr v3, v5

    new-array v3, v3, [B

    .line 306
    .local v3, "sessionKeyInfo":[B
    array-length v5, v7

    const/4 v8, 0x0

    invoke-static {v7, v8, v3, v8, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 307
    array-length v5, v7

    array-length v9, v2

    invoke-static {v2, v8, v3, v5, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 308
    invoke-virtual {v0, v3}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->setSessionKeyInfo([B)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;

    goto :goto_233

    .line 304
    .end local v2    # "staticStsIv":[B
    .end local v3    # "sessionKeyInfo":[B
    .restart local v22    # "staticStsIv":[B
    :cond_231
    move-object/from16 v2, v22

    .line 311
    .end local v22    # "staticStsIv":[B
    .restart local v2    # "staticStsIv":[B
    :cond_233
    :goto_233
    if-eqz v1, :cond_238

    .line 312
    invoke-virtual {v0, v1}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->setRangingRoundIndexes([B)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;

    .line 315
    :cond_238
    invoke-virtual {v0}, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->build()Landroid/ranging/uwb/DlTdoaRangingParams;

    move-result-object v3

    return-object v3

    .line 271
    .end local v0    # "builder":Landroid/ranging/uwb/DlTdoaRangingParams$Builder;
    .end local v2    # "staticStsIv":[B
    .restart local v22    # "staticStsIv":[B
    :cond_23d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "Missing SESSION_ID parameter in UWB Configuration Parameter List."

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 171
    .end local v7    # "vendorId":[B
    .end local v11    # "sessionId":Ljava/lang/Integer;
    .end local v13    # "channelNumber":Ljava/lang/Short;
    .end local v14    # "deviceMacAddress":[B
    .end local v15    # "slotDuration":Ljava/lang/Integer;
    .end local v16    # "rangingDuration":Ljava/lang/Long;
    .end local v17    # "preambleCodeIndex":Ljava/lang/Short;
    .end local v18    # "slotsPerRangingRound":Ljava/lang/Short;
    .end local v21    # "offset":I
    .end local v22    # "staticStsIv":[B
    .end local v23    # "subElementLength":I
    .restart local v10    # "subElementLength":I
    :cond_245
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid UWB Configuration Sub-Element header."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 168
    :cond_24d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid UWB Configuration Sub-Element length."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 164
    :cond_255
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Not enough bytes for UWB Configuration Sub-Element content."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 145
    .end local v10    # "subElementLength":I
    .end local v12    # "subElementDataOffset":I
    :cond_25d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unsupported FiRa Sub-Element type."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 142
    :cond_265
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid FiRa OOB WiFi VSE header."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 136
    :cond_26d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Not enough bytes for FiRa OOB WiFi VSE content."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 133
    :cond_275
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid FiRa OOB WiFi VSE length."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 128
    .end local v4    # "vseLength":I
    .end local v6    # "totalLength":I
    :cond_27d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Not enough bytes for a valid FiRa OOB WiFi VSE."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :sswitch_data_286
    .sparse-switch
        0x4 -> :sswitch_189
        0x6 -> :sswitch_16e
        0x8 -> :sswitch_150
        0x9 -> :sswitch_12d
        0x14 -> :sswitch_10d
        0x1b -> :sswitch_ec
        0x27 -> :sswitch_d4
        0x28 -> :sswitch_bb
        0x9f -> :sswitch_a0
    .end sparse-switch
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 397
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 414
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 415
    :cond_4
    instance-of v1, p1, Landroid/ranging/uwb/DlTdoaRangingParams;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 416
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/ranging/uwb/DlTdoaRangingParams;

    .line 417
    .local v1, "that":Landroid/ranging/uwb/DlTdoaRangingParams;
    iget v3, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    iget v4, v1, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    if-ne v3, v4, :cond_4e

    iget v3, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    iget v4, v1, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    if-ne v3, v4, :cond_4e

    iget v3, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    iget v4, v1, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    if-ne v3, v4, :cond_4e

    iget v3, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    iget v4, v1, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    if-ne v3, v4, :cond_4e

    iget-object v3, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    iget-object v4, v1, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    .line 421
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4e

    iget-object v3, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    iget-object v4, v1, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    .line 422
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_4e

    iget-object v3, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    iget-object v4, v1, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    .line 423
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4e

    iget-object v3, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    iget-object v4, v1, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    .line 424
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_4e

    goto :goto_4f

    :cond_4e
    move v0, v2

    .line 417
    :goto_4f
    return v0
.end method

.method public blacklist getComplexChannel()Landroid/ranging/uwb/UwbComplexChannel;
    .registers 2

    .line 355
    iget-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    return-object v0
.end method

.method public blacklist getDeviceAddress()Landroid/ranging/uwb/UwbAddress;
    .registers 2

    .line 334
    iget-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    return-object v0
.end method

.method public blacklist getRangingIntervalMillis()I
    .registers 2

    .line 364
    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    return v0
.end method

.method public blacklist getRangingRoundIndexes()[B
    .registers 3

    .line 391
    iget-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_f

    :cond_6
    iget-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    iget-object v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    :goto_f
    return-object v0
.end method

.method public blacklist getSessionId()I
    .registers 2

    .line 324
    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    return v0
.end method

.method public blacklist getSessionKeyInfo()[B
    .registers 3

    .line 344
    iget-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_f

    :cond_6
    iget-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    iget-object v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    :goto_f
    return-object v0
.end method

.method public blacklist getSlotDuration()I
    .registers 2

    .line 374
    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    return v0
.end method

.method public blacklist getSlotsPerRangingRound()I
    .registers 2

    .line 383
    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 8

    .line 429
    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    iget-object v3, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    .line 430
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 429
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    .line 431
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    .line 432
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v0, v2

    .line 433
    .end local v1    # "result":I
    .restart local v0    # "result":I
    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 438
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DlTdoaRangingParams{mSessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDeviceAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSessionKeyInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    .line 441
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mComplexChannel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRangingIntervalMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSlotDuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSlotsPerRangingRound="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRangingRoundIndexes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    .line 446
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 438
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 402
    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 403
    iget-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 404
    iget-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 405
    iget-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 406
    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 407
    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 408
    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 409
    iget-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 410
    return-void
.end method
