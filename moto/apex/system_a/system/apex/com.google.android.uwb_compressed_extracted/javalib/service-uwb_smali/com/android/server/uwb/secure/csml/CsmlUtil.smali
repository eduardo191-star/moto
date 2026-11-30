.class public abstract Lcom/android/server/uwb/secure/csml/CsmlUtil;
.super Ljava/lang/Object;
.source "CsmlUtil.java"


# static fields
.field public static final CONTROLEE_INFO_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field private static final EXTENDED_HEAD_LIST_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field public static final OID_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field public static final SESSION_DATA_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field public static final SESSION_ID_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field private static final TERMINATE_SESSION_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field private static final TERMINATE_SESSION_TOP_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field public static final UWB_CONFIG_AVAILABLE_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 44
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->OID_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 46
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, 0x4d

    invoke-direct {v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->EXTENDED_HEAD_LIST_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 48
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, -0x80

    invoke-direct {v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->TERMINATE_SESSION_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 49
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, 0x79

    const/16 v2, -0x41

    invoke-direct {v0, v2, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(BB)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->TERMINATE_SESSION_TOP_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 51
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, -0x79

    invoke-direct {v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->UWB_CONFIG_AVAILABLE_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 52
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, 0x78

    invoke-direct {v0, v2, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(BB)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->SESSION_DATA_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 53
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, -0x7f

    invoke-direct {v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->SESSION_ID_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 54
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, 0x70

    invoke-direct {v0, v2, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(BB)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->CONTROLEE_INFO_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    return-void
.end method

.method public static constructDeepestTagOfGetDoAllContent(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;)[B
    .registers 3

    .line 164
    iget-object p0, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;->literalValue:[B

    const/4 v0, 0x1

    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte v1, v0, v1

    filled-new-array {p0, v0}, [[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/primitives/Bytes;->concat([[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static constructGetDoTlv(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;
    .registers 3

    .line 120
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    sget-object v1, Lcom/android/server/uwb/secure/csml/CsmlUtil;->EXTENDED_HEAD_LIST_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-static {p0}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->constructDeepestTagOfGetDoAllContent(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;)[B

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)V

    return-object v0
.end method

.method public static constructGetOrPutDoTlv(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;
    .registers 3

    .line 149
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    sget-object v1, Lcom/android/server/uwb/secure/csml/CsmlUtil;->EXTENDED_HEAD_LIST_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-direct {v0, v1, p0}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;Lcom/android/server/uwb/secure/iso7816/TlvDatum;)V

    return-object v0
.end method

.method public static constructGetSessionIdGetDoTlv()Lcom/android/server/uwb/secure/iso7816/TlvDatum;
    .registers 3

    .line 139
    sget-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->SESSION_ID_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-static {v0}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->constructDeepestTagOfGetDoAllContent(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;)[B

    move-result-object v0

    .line 140
    new-instance v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    sget-object v2, Lcom/android/server/uwb/secure/csml/CsmlUtil;->SESSION_DATA_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-direct {v1, v2, v0}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)V

    invoke-static {v1}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->constructGetOrPutDoTlv(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object v0

    return-object v0
.end method

.method public static constructSessionDataGetDoTlv()Lcom/android/server/uwb/secure/iso7816/TlvDatum;
    .registers 1

    .line 83
    sget-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->SESSION_DATA_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-static {v0}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->constructGetDoTlv(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object v0

    return-object v0
.end method

.method public static constructTerminateSessionGetDoTlv()Lcom/android/server/uwb/secure/iso7816/TlvDatum;
    .registers 3

    .line 129
    sget-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->TERMINATE_SESSION_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-static {v0}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->constructDeepestTagOfGetDoAllContent(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;)[B

    move-result-object v0

    .line 130
    new-instance v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    sget-object v2, Lcom/android/server/uwb/secure/csml/CsmlUtil;->TERMINATE_SESSION_TOP_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-direct {v1, v2, v0}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)V

    invoke-static {v1}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->constructGetOrPutDoTlv(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object v0

    return-object v0
.end method

.method public static encodeObjectIdentifierAsTlv(Lcom/android/server/uwb/util/ObjectIdentifier;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;
    .registers 3

    .line 111
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    sget-object v1, Lcom/android/server/uwb/secure/csml/CsmlUtil;->OID_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    iget-object p0, p0, Lcom/android/server/uwb/util/ObjectIdentifier;->value:[B

    invoke-direct {v0, v1, p0}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)V

    return-object v0
.end method

.method public static generate256BitRandomKeyInfo()[B
    .registers 2

    .line 281
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    const/16 v1, 0x8

    .line 282
    new-array v1, v1, [B

    .line 283
    invoke-virtual {v0, v1}, Ljava/security/SecureRandom;->nextBytes([B)V

    return-object v1
.end method

.method public static generateRandomSessionId()I
    .registers 2

    .line 183
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 184
    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v1

    :goto_9
    if-gtz v1, :cond_10

    .line 186
    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v1

    goto :goto_9

    :cond_10
    return v1
.end method

.method public static generateSessionData(Lcom/android/server/uwb/secure/csml/UwbCapability;Lcom/android/server/uwb/secure/csml/ControleeInfo;Ljava/util/Optional;Ljava/util/Optional;IZ)Lcom/android/server/uwb/secure/csml/SessionData;
    .registers 9

    .line 218
    new-instance v0, Lcom/android/server/uwb/secure/csml/SessionData$Builder;

    invoke-direct {v0}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;-><init>()V

    .line 219
    new-instance v1, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;

    invoke-direct {v1}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;-><init>()V

    .line 220
    invoke-virtual {p2}, Ljava/util/Optional;->isPresent()Z

    move-result v2

    if-eqz v2, :cond_33

    .line 222
    invoke-virtual {p2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->setSessionId(I)Lcom/android/server/uwb/secure/csml/SessionData$Builder;

    .line 223
    invoke-virtual {v0, p4}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->setSubSessionId(I)Lcom/android/server/uwb/secure/csml/SessionData$Builder;

    .line 224
    invoke-virtual {p3}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    invoke-virtual {v1, p3}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;->setUwbSessionKeyInfo([B)Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;

    if-eqz p5, :cond_3f

    .line 226
    invoke-static {}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->generate256BitRandomKeyInfo()[B

    move-result-object p3

    invoke-virtual {v1, p3}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;->setUwbSubSessionKeyInfo([B)Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;

    goto :goto_3f

    .line 229
    :cond_33
    invoke-virtual {v0, p4}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->setSessionId(I)Lcom/android/server/uwb/secure/csml/SessionData$Builder;

    if-eqz p5, :cond_3f

    .line 231
    invoke-static {}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->generate256BitRandomKeyInfo()[B

    move-result-object p3

    invoke-virtual {v1, p3}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;->setUwbSessionKeyInfo([B)Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;

    .line 234
    :cond_3f
    :goto_3f
    invoke-virtual {p2}, Ljava/util/Optional;->isPresent()Z

    move-result p3

    if-nez p3, :cond_47

    if-eqz p5, :cond_4e

    .line 235
    :cond_47
    invoke-virtual {v1}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$Builder;->build()Lcom/android/server/uwb/secure/csml/SecureRangingInfo;

    move-result-object p3

    invoke-virtual {v0, p3}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->setSecureRangingInfo(Lcom/android/server/uwb/secure/csml/SecureRangingInfo;)Lcom/android/server/uwb/secure/csml/SessionData$Builder;

    .line 237
    :cond_4e
    iget-object p3, p1, Lcom/android/server/uwb/secure/csml/ControleeInfo;->mUwbCapability:Ljava/util/Optional;

    invoke-virtual {p3}, Ljava/util/Optional;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_5b

    .line 239
    invoke-virtual {v0}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->build()Lcom/android/server/uwb/secure/csml/SessionData;

    move-result-object p0

    return-object p0

    .line 241
    :cond_5b
    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/ControleeInfo;->mUwbCapability:Ljava/util/Optional;

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/secure/csml/UwbCapability;

    .line 242
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isCompatibleTo(Lcom/android/server/uwb/secure/csml/UwbCapability;)Z

    move-result p3

    if-eqz p3, :cond_109

    .line 246
    new-instance p3, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    invoke-direct {p3}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;-><init>()V

    .line 247
    iget-object p4, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 248
    invoke-virtual {p0, p4}, Lcom/android/server/uwb/secure/csml/UwbCapability;->getPreferredPhyVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object p4

    .line 247
    invoke-virtual {p3, p4}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setPhyVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 249
    iget-object p4, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 250
    invoke-virtual {p0, p4}, Lcom/android/server/uwb/secure/csml/UwbCapability;->getPreferredMacVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object p4

    .line 249
    invoke-virtual {p3, p4}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setMacVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 251
    iget-object p4, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mStsConfig:Ljava/util/Optional;

    .line 252
    invoke-virtual {p2}, Ljava/util/Optional;->isPresent()Z

    move-result p5

    invoke-virtual {p0, p4, p5}, Lcom/android/server/uwb/secure/csml/UwbCapability;->getPreferredStsConfig(Ljava/util/Optional;Z)I

    move-result p4

    .line 251
    invoke-virtual {p3, p4}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setStsConfig(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 253
    iget-object p4, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    invoke-virtual {p0, p4}, Lcom/android/server/uwb/secure/csml/UwbCapability;->getPreferredChannel(Ljava/util/Optional;)Ljava/util/Optional;

    move-result-object p4

    .line 254
    invoke-virtual {p4}, Ljava/util/Optional;->isEmpty()Z

    move-result p5

    if-nez p5, :cond_102

    .line 257
    invoke-virtual {p4}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Integer;

    invoke-virtual {p3, p4}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setChannel(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 258
    iget-object p4, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mCcConstraintLength:Ljava/util/Optional;

    .line 259
    invoke-virtual {p0, p4}, Lcom/android/server/uwb/secure/csml/UwbCapability;->getPreferredConstrainLengthOfConvolutionalCode(Ljava/util/Optional;)I

    move-result p4

    .line 258
    invoke-virtual {p3, p4}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setCcConstraintLength(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 261
    iget-object p4, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mHoppingMode:Ljava/util/Optional;

    invoke-virtual {p0, p4}, Lcom/android/server/uwb/secure/csml/UwbCapability;->getPreferredHoppingMode(Ljava/util/Optional;)Z

    move-result p4

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setHoppingMode(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 262
    iget-object p4, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRframeConfig:Ljava/util/Optional;

    invoke-virtual {p0, p4}, Lcom/android/server/uwb/secure/csml/UwbCapability;->getPreferredRframeConfig(Ljava/util/Optional;)I

    move-result p4

    invoke-virtual {p3, p4}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setRframeConfig(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 264
    invoke-virtual {p2}, Ljava/util/Optional;->isEmpty()Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    .line 263
    invoke-virtual {p3, p2}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setMultiNodeMode(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 265
    iget-object p2, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mScheduledMode:Ljava/util/Optional;

    invoke-virtual {p0, p2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->getPreferredScheduleMode(Ljava/util/Optional;)I

    move-result p2

    invoke-virtual {p3, p2}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setScheduleMode(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 266
    iget-object p2, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mBlockStriding:Ljava/util/Optional;

    .line 267
    invoke-virtual {p0, p2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->getPreferredBlockStriding(Ljava/util/Optional;)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 266
    invoke-virtual {p3, p2}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setBlockStriding(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 268
    iget-object p2, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRangingMethod:Ljava/util/Optional;

    .line 269
    invoke-virtual {p0, p2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->getPreferredRangingMethod(Ljava/util/Optional;)I

    move-result p2

    .line 268
    invoke-virtual {p3, p2}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setRangingMethod(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 270
    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mExtendedMacSupport:Ljava/util/Optional;

    .line 271
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/secure/csml/UwbCapability;->getPreferredMacAddressMode(Ljava/util/Optional;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 270
    invoke-virtual {p3, p0}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->setMacAddressMode(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;

    .line 273
    invoke-virtual {p3}, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->build()Lcom/android/server/uwb/secure/csml/ConfigurationParams;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->setConfigParams(Lcom/android/server/uwb/secure/csml/ConfigurationParams;)Lcom/android/server/uwb/secure/csml/SessionData$Builder;

    .line 275
    invoke-virtual {v0}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->build()Lcom/android/server/uwb/secure/csml/SessionData;

    move-result-object p0

    return-object p0

    .line 255
    :cond_102
    const-string p0, "no common channel supported by both devices."

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 243
    :cond_109
    const-string p0, "devices are not compatible."

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static isControleeInfoDo([B)Z
    .registers 2

    .line 92
    sget-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->CONTROLEE_INFO_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-static {v0, p0}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->isSpecifiedDo(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)Z

    move-result p0

    return p0
.end method

.method public static isSessionDataDo([B)Z
    .registers 2

    .line 76
    sget-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->SESSION_DATA_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-static {v0, p0}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->isSpecifiedDo(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)Z

    move-result p0

    return p0
.end method

.method private static isSpecifiedDo(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)Z
    .registers 2

    .line 96
    invoke-static {p1}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseOneTlv([B)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p1

    if-eqz p1, :cond_10

    .line 97
    iget-object p1, p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->tag:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method
