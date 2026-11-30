.class public Lcom/android/server/uwb/params/GenericDecoder;
.super Lcom/android/server/uwb/params/TlvDecoder;
.source "GenericDecoder.java"


# instance fields
.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/UwbInjector;)V
    .registers 2

    .line 44
    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvDecoder;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/server/uwb/params/GenericDecoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-void
.end method

.method private getSpecificationParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;
    .registers 7

    .line 60
    const-string v0, "GenericDecoder"

    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;-><init>()V

    .line 62
    :try_start_7
    const-string v2, "fira"

    iget-object v3, p0, Lcom/android/server/uwb/params/GenericDecoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 63
    invoke-static {v2, v3}, Lcom/android/server/uwb/params/TlvDecoder;->getDecoder(Ljava/lang/String;Lcom/android/server/uwb/UwbInjector;)Lcom/android/server/uwb/params/TlvDecoder;

    move-result-object v2

    const-class v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    invoke-virtual {v2, p1, v3, p2}, Lcom/android/server/uwb/params/TlvDecoder;->getParams(Lcom/android/server/uwb/params/TlvDecoderBuffer;Ljava/lang/Class;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object v2

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    .line 65
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->setFiraSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    :try_end_1a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_1a} :catch_1b

    goto :goto_21

    :catch_1b
    move-exception v2

    .line 67
    const-string v3, "Failed to decode FIRA capabilities"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 70
    :goto_21
    :try_start_21
    const-string v2, "ccc"

    iget-object v3, p0, Lcom/android/server/uwb/params/GenericDecoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 71
    invoke-static {v2, v3}, Lcom/android/server/uwb/params/TlvDecoder;->getDecoder(Ljava/lang/String;Lcom/android/server/uwb/UwbInjector;)Lcom/android/server/uwb/params/TlvDecoder;

    move-result-object v2

    const-class v3, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    invoke-virtual {v2, p1, v3, p2}, Lcom/android/server/uwb/params/TlvDecoder;->getParams(Lcom/android/server/uwb/params/TlvDecoderBuffer;Ljava/lang/Class;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object v2

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    .line 73
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->setCccSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    :try_end_34
    .catch Ljava/lang/IllegalArgumentException; {:try_start_21 .. :try_end_34} :catch_35

    goto :goto_3b

    :catch_35
    move-exception v2

    .line 75
    const-string v3, "Failed to decode CCC capabilities"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 78
    :goto_3b
    :try_start_3b
    const-string v2, "aliro"

    iget-object v3, p0, Lcom/android/server/uwb/params/GenericDecoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 79
    invoke-static {v2, v3}, Lcom/android/server/uwb/params/TlvDecoder;->getDecoder(Ljava/lang/String;Lcom/android/server/uwb/UwbInjector;)Lcom/android/server/uwb/params/TlvDecoder;

    move-result-object v2

    const-class v3, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    invoke-virtual {v2, p1, v3, p2}, Lcom/android/server/uwb/params/TlvDecoder;->getParams(Lcom/android/server/uwb/params/TlvDecoderBuffer;Ljava/lang/Class;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object v2

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    .line 81
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->setAliroSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    :try_end_4e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3b .. :try_end_4e} :catch_4f

    goto :goto_55

    :catch_4f
    move-exception v2

    .line 83
    const-string v3, "Failed to decode ALIRO capabilities"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 86
    :goto_55
    :try_start_55
    const-string v2, "radar"

    iget-object p0, p0, Lcom/android/server/uwb/params/GenericDecoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 87
    invoke-static {v2, p0}, Lcom/android/server/uwb/params/TlvDecoder;->getDecoder(Ljava/lang/String;Lcom/android/server/uwb/UwbInjector;)Lcom/android/server/uwb/params/TlvDecoder;

    move-result-object p0

    const-class v2, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    .line 88
    invoke-virtual {p0, p1, v2, p2}, Lcom/android/server/uwb/params/TlvDecoder;->getParams(Lcom/android/server/uwb/params/TlvDecoderBuffer;Ljava/lang/Class;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object p0

    check-cast p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    .line 89
    invoke-virtual {v1, p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->setRadarSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    :try_end_68
    .catch Ljava/lang/IllegalArgumentException; {:try_start_55 .. :try_end_68} :catch_69

    goto :goto_6e

    .line 91
    :catch_69
    const-string p0, "Failed to decode Radar capabilities"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6e
    const/16 p0, 0xc0

    .line 94
    :try_start_70
    invoke-virtual {p1, p0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    if-eqz p0, :cond_7e

    const/4 p0, 0x1

    .line 96
    invoke-virtual {v1, p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->hasPowerStatsSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    :try_end_7e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_70 .. :try_end_7e} :catch_7e

    :catch_7e
    :cond_7e
    const/16 p0, 0xc1

    .line 103
    :try_start_80
    invoke-virtual {p1, p0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    .line 104
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    move-result-object p2

    .line 103
    invoke-static {p0, p2}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p0

    .line 102
    invoke-virtual {v1, p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->setAntennaModeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    :try_end_93
    .catch Ljava/lang/IllegalArgumentException; {:try_start_80 .. :try_end_93} :catch_93

    :catch_93
    const/16 p0, 0xeb

    .line 110
    :try_start_95
    invoke-virtual {p1, p0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 111
    invoke-virtual {v1, p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->setMaxSupportedSessionCount(I)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    :try_end_a0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_95 .. :try_end_a0} :catch_a1

    goto :goto_a6

    .line 113
    :catch_a1
    const-string p0, "SUPPORTED_MAX_SESSION_COUNT not found"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    :goto_a6
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getParams(Lcom/android/server/uwb/params/TlvDecoderBuffer;Ljava/lang/Class;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/base/Params;
    .registers 5

    .line 52
    const-class v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d

    .line 53
    invoke-direct {p0, p1, p3}, Lcom/android/server/uwb/params/GenericDecoder;->getSpecificationParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object p0

    return-object p0

    :cond_d
    const/4 p0, 0x0

    return-object p0
.end method
