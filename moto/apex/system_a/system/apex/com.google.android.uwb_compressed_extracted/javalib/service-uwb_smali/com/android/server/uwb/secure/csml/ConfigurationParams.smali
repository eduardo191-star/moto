.class public Lcom/android/server/uwb/secure/csml/ConfigurationParams;
.super Ljava/lang/Object;
.source "ConfigurationParams.java"


# instance fields
.field public final mBlockStriding:Ljava/util/Optional;

.field public final mCcConstraintLength:Ljava/util/Optional;

.field public final mChannel:Ljava/util/Optional;

.field public final mControleeShortMacAddress:Ljava/util/Optional;

.field public final mControllerMacAddress:Ljava/util/Optional;

.field public final mDeviceRole:Ljava/util/Optional;

.field public final mHoppingMode:Ljava/util/Optional;

.field public final mKeyRotationRate:Ljava/util/Optional;

.field public final mMacAddressMode:Ljava/util/Optional;

.field public final mMacFcsType:Ljava/util/Optional;

.field public final mMacVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field public final mMaxContentionPhaseLength:Ljava/util/Optional;

.field public final mMaxRangingRoundRetry:Ljava/util/Optional;

.field public final mMultiNodeMode:Ljava/util/Optional;

.field public final mPhyVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field public final mPreambleCodeIndex:Ljava/util/Optional;

.field public final mPrfMode:Ljava/util/Optional;

.field public final mRangingIntervalMs:Ljava/util/Optional;

.field public final mRangingMethod:Ljava/util/Optional;

.field public final mRangingTimeStruct:Ljava/util/Optional;

.field public final mResultReportConfig:Ljava/util/Optional;

.field public final mRframeConfig:Ljava/util/Optional;

.field public final mScheduleMode:Ljava/util/Optional;

.field public final mSlotDuration:Ljava/util/Optional;

.field public final mSlotsPerRangingRound:Ljava/util/Optional;

.field public final mSp0PhyParameterSet:Ljava/util/Optional;

.field public final mSp1PhyParameterSet:Ljava/util/Optional;

.field public final mSp3PhyParameterSet:Ljava/util/Optional;

.field public final mStsConfig:Ljava/util/Optional;

.field public final mUwbInitiationTime:Ljava/util/Optional;


# direct methods
.method public static synthetic $r8$lambda$-VpaKTIAWddrWRIYuldpDig1BxI(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x91

    .line 229
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    .line 228
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$1rpOgRG-UUZ65s6Opr11PxRDJmk(Lcom/android/server/uwb/secure/csml/ConfigurationParams;Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->lambda$toBytes$26(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2URY06aVl_6Z_1nzdaLGDePLFdY(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x97

    .line 269
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$3VCksG9Tu-KNiD2jpkxOHOl4_2I(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Boolean;)V
    .registers 3

    .line 207
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    int-to-byte p1, p1

    const/16 v0, 0x89

    .line 206
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$7Q-_VjbHEDbqo9LvBDBDPCBSujo(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x8b

    .line 212
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$8NpOjXT0pTo1DZl_fA2UGsi7_Fg(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Boolean;)V
    .registers 3

    .line 210
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    int-to-byte p1, p1

    const/16 v0, 0x8a

    .line 209
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$AJjcyUq-qH1KxXg0oiBkOIUcwhQ(Lcom/android/server/uwb/secure/csml/ConfigurationParams;Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->lambda$toBytes$25(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EJ-Bb-rUPoozriLg07gbjDBtm0A(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x8d

    .line 218
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$FXrl4ITzhwHJU1ipPrVJVsubgSw(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x83

    .line 187
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    .line 186
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$LRngbF2kq0fyYyjbTvuNSsK8EJc(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x8c

    .line 215
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    .line 214
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$Mv63KF5RIDMau1LRt-nJhBjerzk(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Byte;)V
    .registers 3

    const/16 v0, 0x86

    .line 198
    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$OmnkmhnYMzt6xDTawONjGRAxPwA(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/4 v0, 0x2

    .line 276
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 278
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 277
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 278
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    const/16 v0, 0x99

    .line 276
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$QB7omvNKwdfY4V82gTDNnzoI-iY(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x82

    .line 184
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    .line 183
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$RGlh2KkWuutMiezGlV6gLnzZnYY(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x84

    .line 192
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$U7nREV-UGTJUtqBSUynwf638DME(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x92

    .line 235
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$VBSiPdyrnd6UVfJ5TpZbNOlK_q0(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x98

    .line 273
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    .line 272
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$WNWm0WUl_mLAL7EiFlb0283wkdQ(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x85

    .line 195
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$axvteJcIZql2HD_5axysFQRLv5U(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x87

    .line 201
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$f1gZmZuXcX-7ZIzXP9KFS4RiIn8(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x8f

    .line 223
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    .line 222
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$g9WHRKaa2Ww0QPNskViSCq9GcgM(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/4 v0, 0x2

    .line 281
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 283
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 282
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 283
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    const/16 v0, 0x9a

    .line 281
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$iH7MHiUdhYCQs4znD6PPJ8_wfrg(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x92

    .line 232
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$jlmVCUeSjZ767swH65OrFcHZPGw(Lcom/android/server/uwb/params/TlvBuffer$Builder;Landroid/uwb/UwbAddress;)V
    .registers 3

    const/16 v0, 0x95

    .line 262
    invoke-virtual {p1}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object p1

    .line 261
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$kMg4yQPBCN5MIe08V-Dc1Z0m6ks(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x8e

    .line 220
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$p0wlr_pGXBrqBKFhX_XdsQVBlPk(Lcom/android/server/uwb/params/TlvBuffer$Builder;Landroid/uwb/UwbAddress;)V
    .registers 3

    const/16 v0, 0x96

    .line 266
    invoke-virtual {p1}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object p1

    .line 265
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$pnyvPbQ7N1z_Cgs1zlyJoSAbGtw(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/4 v0, 0x2

    .line 294
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 296
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 295
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 296
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    const/16 v0, 0x9d

    .line 294
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$qM9At1SIZ7-XFj5VsdRm0-Xt02A(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x94

    .line 258
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$qfLUWt8sA1bC7ZJiEh-hSLuT1h4(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Boolean;)V
    .registers 3

    .line 204
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    int-to-byte p1, p1

    const/16 v0, 0x88

    .line 203
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$xnX574iXW5TLU8NnuFFqyC5aZng(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    const/16 v0, 0x90

    .line 226
    invoke-virtual {p1}, Ljava/lang/Integer;->byteValue()B

    move-result p1

    .line 225
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V
    .registers 31

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mPhyVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 137
    iput-object p2, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMacVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 138
    iput-object p3, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mDeviceRole:Ljava/util/Optional;

    .line 139
    iput-object p4, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mRangingMethod:Ljava/util/Optional;

    .line 140
    iput-object p5, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mStsConfig:Ljava/util/Optional;

    .line 141
    iput-object p6, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMultiNodeMode:Ljava/util/Optional;

    .line 142
    iput-object p7, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mRangingTimeStruct:Ljava/util/Optional;

    .line 143
    iput-object p8, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mScheduleMode:Ljava/util/Optional;

    .line 144
    iput-object p9, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mHoppingMode:Ljava/util/Optional;

    .line 145
    iput-object p10, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mBlockStriding:Ljava/util/Optional;

    .line 146
    iput-object p11, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mUwbInitiationTime:Ljava/util/Optional;

    .line 147
    iput-object p12, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mChannel:Ljava/util/Optional;

    .line 148
    iput-object p13, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mRframeConfig:Ljava/util/Optional;

    .line 149
    iput-object p14, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mCcConstraintLength:Ljava/util/Optional;

    .line 150
    iput-object p15, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mPrfMode:Ljava/util/Optional;

    move-object/from16 p1, p16

    .line 151
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSp0PhyParameterSet:Ljava/util/Optional;

    move-object/from16 p1, p17

    .line 152
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSp1PhyParameterSet:Ljava/util/Optional;

    move-object/from16 p1, p18

    .line 153
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSp3PhyParameterSet:Ljava/util/Optional;

    move-object/from16 p1, p19

    .line 154
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mPreambleCodeIndex:Ljava/util/Optional;

    move-object/from16 p1, p20

    .line 155
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mResultReportConfig:Ljava/util/Optional;

    move-object/from16 p1, p21

    .line 156
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMacAddressMode:Ljava/util/Optional;

    move-object/from16 p1, p22

    .line 157
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mControleeShortMacAddress:Ljava/util/Optional;

    move-object/from16 p1, p23

    .line 158
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mControllerMacAddress:Ljava/util/Optional;

    move-object/from16 p1, p24

    .line 159
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSlotsPerRangingRound:Ljava/util/Optional;

    move-object/from16 p1, p25

    .line 160
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMaxContentionPhaseLength:Ljava/util/Optional;

    move-object/from16 p1, p26

    .line 161
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSlotDuration:Ljava/util/Optional;

    move-object/from16 p1, p27

    .line 162
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mRangingIntervalMs:Ljava/util/Optional;

    move-object/from16 p1, p28

    .line 163
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mKeyRotationRate:Ljava/util/Optional;

    move-object/from16 p1, p29

    .line 164
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMacFcsType:Ljava/util/Optional;

    move-object/from16 p1, p30

    .line 165
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMaxRangingRoundRetry:Ljava/util/Optional;

    return-void
.end method

.method static fromBytes([B)Lcom/android/server/uwb/secure/csml/ConfigurationParams;
    .registers 8

    .line 326
    new-instance v0, Lcom/android/server/uwb/params/TlvDecoderBuffer;

    const/16 v1, 0x1e

    invoke-direct {v0, p0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;-><init>([BI)V

    .line 328
    invoke-virtual {v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->parse()Z

    .line 329
    new-instance p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    invoke-direct {p0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;-><init>()V

    const/16 v1, 0x80

    .line 331
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_2d

    .line 332
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v1

    .line 333
    array-length v2, v1

    if-ne v2, v3, :cond_2d

    .line 334
    new-instance v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    aget-byte v6, v1, v4

    aget-byte v1, v1, v5

    invoke-direct {v2, v6, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    .line 336
    invoke-virtual {p0, v2}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setPhyVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_2d
    const/16 v1, 0x81

    .line 339
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_48

    .line 340
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v1

    .line 341
    array-length v2, v1

    if-ne v2, v3, :cond_48

    .line 342
    new-instance v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    aget-byte v6, v1, v4

    aget-byte v1, v1, v5

    invoke-direct {v2, v6, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    .line 344
    invoke-virtual {p0, v2}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setMacVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_48
    const/16 v1, 0x82

    .line 347
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_5b

    .line 348
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setDeviceRole(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_5b
    const/16 v1, 0x83

    .line 350
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_6e

    .line 352
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    .line 351
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setRangingMethod(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_6e
    const/16 v1, 0x84

    .line 354
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_81

    .line 355
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setStsConfig(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_81
    const/16 v1, 0x85

    .line 357
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_94

    .line 359
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    .line 358
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setMultiNodeMode(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_94
    const/16 v1, 0x86

    .line 361
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_a3

    .line 362
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setRangingTimeStruct(Ljava/lang/Byte;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_a3
    const/16 v1, 0x87

    .line 364
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_b6

    .line 365
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setScheduleMode(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_b6
    const/16 v1, 0x88

    .line 367
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_d2

    .line 368
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    if-ne v1, v5, :cond_ca

    move v1, v5

    goto :goto_cb

    :cond_ca
    move v1, v4

    :goto_cb
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setHoppingMode(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_d2
    const/16 v1, 0x89

    .line 370
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_ee

    .line 371
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    if-ne v1, v5, :cond_e6

    move v1, v5

    goto :goto_e7

    :cond_e6
    move v1, v4

    :goto_e7
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setBlockStriding(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_ee
    const/16 v1, 0x8a

    .line 373
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_108

    .line 375
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    if-ne v1, v5, :cond_101

    move v4, v5

    :cond_101
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 374
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setUwbInitiationTime(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_108
    const/16 v1, 0x8b

    .line 377
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_11f

    .line 378
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setChannel(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_11f
    const/16 v1, 0x8c

    .line 380
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_132

    .line 381
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setRframeConfig(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_132
    const/16 v1, 0x8d

    .line 383
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_145

    .line 385
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    .line 384
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setCcConstraintLength(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_145
    const/16 v1, 0x8e

    .line 387
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_15c

    .line 388
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setPrfMode(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_15c
    const/16 v1, 0x8f

    .line 390
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_173

    .line 392
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 391
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setSp0PhyParameterSet(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_173
    const/16 v1, 0x90

    .line 394
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_18a

    .line 396
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 395
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setSp1PhyParameterSet(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_18a
    const/16 v1, 0x91

    .line 398
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_1a1

    .line 400
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 399
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setSp3PhyParameterSet(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_1a1
    const/16 v1, 0x92

    .line 402
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_1b8

    .line 404
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Byte;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 403
    invoke-virtual {p0, v2}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setPreambleCodeIndex(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 406
    :cond_1b8
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_1cd

    .line 408
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 407
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setPreambleCodeIndex(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_1cd
    const/16 v1, 0x93

    .line 410
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_217

    .line 411
    const-class v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-static {v1}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v1

    const/16 v2, 0x93

    .line 413
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    .line 414
    invoke-static {v2, v5}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_1f0

    .line 415
    sget-object v4, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_AZIMUTH_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v1, v4}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 417
    :cond_1f0
    invoke-static {v2, v3}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_1fb

    .line 418
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FULL_AZIMUTH_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v1, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_1fb
    const/4 v3, 0x4

    .line 420
    invoke-static {v2, v3}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_207

    .line 421
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_ELEVATION_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v1, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_207
    const/16 v3, 0x8

    .line 423
    invoke-static {v2, v3}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_214

    .line 424
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FOM_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 426
    :cond_214
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setResultReportConfig(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_217
    const/16 v1, 0x94

    .line 428
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_230

    const/16 v1, 0x94

    .line 430
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 429
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setMacAddressMode(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_230
    const/16 v1, 0x95

    .line 432
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_245

    const/16 v1, 0x95

    .line 434
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v1

    .line 433
    invoke-static {v1}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v1

    .line 435
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setControleeShortMacAddress(Landroid/uwb/UwbAddress;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_245
    const/16 v1, 0x96

    .line 437
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_25a

    const/16 v1, 0x96

    .line 439
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v1

    .line 438
    invoke-static {v1}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v1

    .line 440
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setControllerMacAddress(Landroid/uwb/UwbAddress;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_25a
    const/16 v1, 0x97

    .line 442
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_273

    const/16 v1, 0x97

    .line 444
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 443
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setSlotsPerRangingRound(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_273
    const/16 v1, 0x98

    .line 446
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_28c

    const/16 v1, 0x98

    .line 448
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 447
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setMaxContentionPhaseLength(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_28c
    const/16 v1, 0x99

    .line 450
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_2a9

    const/16 v1, 0x99

    .line 452
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 451
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setSlotDuration(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_2a9
    const/16 v1, 0x9a

    .line 454
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_2c6

    const/16 v1, 0x9a

    .line 457
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v1

    .line 456
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 457
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 456
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 455
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setRangingIntervalMs(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_2c6
    const/16 v1, 0x9b

    .line 459
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_2df

    const/16 v1, 0x9b

    .line 461
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 460
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setKeyRotationRate(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_2df
    const/16 v1, 0x9c

    .line 463
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_2f8

    const/16 v1, 0x9c

    .line 465
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 464
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setMaxContentionPhaseLength(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    :cond_2f8
    const/16 v1, 0x9d

    .line 467
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_315

    const/16 v1, 0x9d

    .line 469
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 468
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setMaxRangingRoundRetry(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 471
    :cond_315
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->build()Lcom/android/server/uwb/secure/csml/ConfigurationParams;

    move-result-object p0

    return-object p0
.end method

.method private static isBitSet(II)Z
    .registers 2

    .line 0
    and-int/2addr p0, p1

    if-eqz p0, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method private static isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z
    .registers 2

    .line 308
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_7

    .line 311
    :catch_4
    :try_start_4
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B
    :try_end_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_7} :catch_9

    :goto_7
    const/4 p0, 0x1

    return p0

    :catch_9
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$toBytes$25(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    .line 286
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mKeyRotationRate:Ljava/util/Optional;

    .line 287
    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->byteValue()B

    move-result p0

    const/16 p2, 0x9b

    .line 286
    invoke-virtual {p1, p2, p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method private synthetic lambda$toBytes$26(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 3

    .line 290
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMacFcsType:Ljava/util/Optional;

    .line 291
    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->byteValue()B

    move-result p0

    const/16 p2, 0x94

    .line 290
    invoke-virtual {p1, p2, p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method


# virtual methods
.method toBytes()[B
    .registers 7

    .line 173
    new-instance v0, Lcom/android/server/uwb/params/TlvBuffer$Builder;

    invoke-direct {v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;-><init>()V

    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mPhyVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 175
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v1

    int-to-byte v1, v1

    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mPhyVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 176
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v2

    int-to-byte v2, v2

    const/4 v3, 0x2

    new-array v4, v3, [B

    const/4 v5, 0x0

    aput-byte v1, v4, v5

    const/4 v1, 0x1

    aput-byte v2, v4, v1

    const/16 v2, 0x80

    .line 174
    invoke-virtual {v0, v2, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMacVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 179
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v2

    int-to-byte v2, v2

    iget-object v4, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMacVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 180
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v4

    int-to-byte v4, v4

    new-array v3, v3, [B

    aput-byte v2, v3, v5

    aput-byte v4, v3, v1

    const/16 v1, 0x81

    .line 178
    invoke-virtual {v0, v1, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v0

    .line 183
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mDeviceRole:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 186
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mRangingMethod:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda11;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 191
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mStsConfig:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda20;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda20;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 194
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMultiNodeMode:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda21;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda21;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 197
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mRangingTimeStruct:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda22;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 200
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mScheduleMode:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda23;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda23;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 203
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mHoppingMode:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda24;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda24;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 206
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mBlockStriding:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda25;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda25;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 209
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mUwbInitiationTime:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda26;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda26;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 212
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mChannel:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda27;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda27;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 214
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mRframeConfig:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 217
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mCcConstraintLength:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 220
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mPrfMode:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 222
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSp0PhyParameterSet:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 225
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSp1PhyParameterSet:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 228
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSp3PhyParameterSet:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 231
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mPreambleCodeIndex:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda7;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 234
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mPreambleCodeIndex:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 237
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mResultReportConfig:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_144

    .line 239
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mResultReportConfig:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/EnumSet;

    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_AZIMUTH_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 243
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mResultReportConfig:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FULL_AZIMUTH_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_119

    or-int/lit8 v1, v1, 0x2

    int-to-byte v1, v1

    .line 247
    :cond_119
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mResultReportConfig:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_ELEVATION_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12c

    or-int/lit8 v1, v1, 0x4

    int-to-byte v1, v1

    .line 251
    :cond_12c
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mResultReportConfig:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FOM_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13f

    or-int/lit8 v1, v1, 0x8

    int-to-byte v1, v1

    :cond_13f
    const/16 v2, 0x93

    .line 254
    invoke-virtual {v0, v2, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 257
    :cond_144
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMacAddressMode:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda9;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 260
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mControleeShortMacAddress:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda10;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 264
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mControllerMacAddress:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda12;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 268
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSlotsPerRangingRound:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda13;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 271
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMaxContentionPhaseLength:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda14;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 275
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSlotDuration:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda15;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 280
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mRangingIntervalMs:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda16;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 285
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mKeyRotationRate:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/uwb/secure/csml/ConfigurationParams;Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 289
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMacFcsType:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/uwb/secure/csml/ConfigurationParams;Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 293
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMaxRangingRoundRetry:Ljava/util/Optional;

    new-instance v1, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda19;

    invoke-direct {v1, v0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {p0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 298
    invoke-virtual {v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->build()Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/params/TlvBuffer;->getByteArray()[B

    move-result-object p0

    return-object p0
.end method
