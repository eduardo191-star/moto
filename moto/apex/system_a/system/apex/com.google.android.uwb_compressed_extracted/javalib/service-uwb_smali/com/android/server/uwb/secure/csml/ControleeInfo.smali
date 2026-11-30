.class public Lcom/android/server/uwb/secure/csml/ControleeInfo;
.super Ljava/lang/Object;
.source "ControleeInfo.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "ControleeInfo"

.field public static UWB_CONTROLEE_INFO_VERSION_MAJOR:I = 0x1

.field public static UWB_CONTROLEE_INFO_VERSION_MAJOR_CURRENT:I = 0x1

.field public static UWB_CONTROLEE_INFO_VERSION_MINOR:I = 0x1

.field public static UWB_CONTROLEE_INFO_VERSION_MINOR_CURRENT:I = 0x1


# instance fields
.field public mUwbCapability:Ljava/util/Optional;


# direct methods
.method public static synthetic $r8$lambda$RupXRCNyvmrWyRA9gb7gm3WF7ag(Lcom/android/server/uwb/params/TlvBuffer$Builder;Lcom/android/server/uwb/secure/csml/UwbCapability;)V
    .registers 3

    const/16 v0, 0xa3

    .line 62
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/csml/UwbCapability;->toBytes()[B

    move-result-object p1

    .line 61
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Ljava/util/Optional;)V
    .registers 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ControleeInfo;->mUwbCapability:Ljava/util/Optional;

    return-void
.end method

.method public static fromBytes([B)Lcom/android/server/uwb/secure/csml/ControleeInfo;
    .registers 4

    .line 89
    new-instance v0, Lcom/android/server/uwb/params/TlvDecoderBuffer;

    const/4 v1, 0x6

    invoke-direct {v0, p0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;-><init>([BI)V

    .line 90
    invoke-virtual {v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->parse()Z

    const/16 p0, 0x80

    .line 92
    invoke-static {v0, p0}, Lcom/android/server/uwb/secure/csml/ControleeInfo;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_59

    .line 93
    invoke-virtual {v0, p0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object p0

    .line 94
    array-length v1, p0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_3c

    invoke-static {p0}, Lcom/android/server/uwb/secure/csml/ControleeInfo;->versionCheck([B)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 95
    new-instance p0, Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;

    invoke-direct {p0}, Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;-><init>()V

    const/16 v1, 0xa3

    .line 96
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/ControleeInfo;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_37

    .line 97
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v0

    .line 99
    invoke-static {v0}, Lcom/android/server/uwb/secure/csml/UwbCapability;->fromBytes([B)Lcom/android/server/uwb/secure/csml/UwbCapability;

    move-result-object v0

    .line 98
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;->setUwbCapability(Lcom/android/server/uwb/secure/csml/UwbCapability;)Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;

    .line 101
    :cond_37
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;->build()Lcom/android/server/uwb/secure/csml/ControleeInfo;

    move-result-object p0

    return-object p0

    .line 103
    :cond_3c
    sget-object v0, Lcom/android/server/uwb/secure/csml/ControleeInfo;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UWB_CONTROLEE_INFO_VERSION "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " Not supported"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_60

    .line 106
    :cond_59
    sget-object p0, Lcom/android/server/uwb/secure/csml/ControleeInfo;->TAG:Ljava/lang/String;

    const-string v0, "Controlee info version is not included. Failure !"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    :goto_60
    new-instance p0, Lcom/android/server/uwb/secure/csml/ControleeInfo;

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/csml/ControleeInfo;-><init>(Ljava/util/Optional;)V

    return-object p0
.end method

.method private static isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z
    .registers 2

    .line 70
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_7

    .line 73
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

.method private static versionCheck([B)Z
    .registers 4

    const/4 v0, 0x0

    .line 112
    aget-byte v1, p0, v0

    sget v2, Lcom/android/server/uwb/secure/csml/ControleeInfo;->UWB_CONTROLEE_INFO_VERSION_MAJOR:I

    if-ne v1, v2, :cond_f

    const/4 v1, 0x1

    aget-byte p0, p0, v1

    sget v2, Lcom/android/server/uwb/secure/csml/ControleeInfo;->UWB_CONTROLEE_INFO_VERSION_MINOR:I

    if-ne p0, v2, :cond_f

    return v1

    :cond_f
    return v0
.end method


# virtual methods
.method public toBytes()[B
    .registers 6

    .line 56
    new-instance v0, Lcom/android/server/uwb/params/TlvBuffer$Builder;

    invoke-direct {v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;-><init>()V

    sget v1, Lcom/android/server/uwb/secure/csml/ControleeInfo;->UWB_CONTROLEE_INFO_VERSION_MAJOR_CURRENT:I

    int-to-byte v1, v1

    sget v2, Lcom/android/server/uwb/secure/csml/ControleeInfo;->UWB_CONTROLEE_INFO_VERSION_MINOR_CURRENT:I

    int-to-byte v2, v2

    const/4 v3, 0x2

    new-array v3, v3, [B

    const/4 v4, 0x0

    aput-byte v1, v3, v4

    const/4 v1, 0x1

    aput-byte v2, v3, v1

    const/16 v1, 0x80

    .line 57
    invoke-virtual {v0, v1, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v0

    .line 61
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/ControleeInfo;->mUwbCapability:Ljava/util/Optional;

    new-instance v1, Lcom/android/server/uwb/secure/csml/ControleeInfo$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/android/server/uwb/secure/csml/ControleeInfo$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {p0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 64
    invoke-virtual {v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->build()Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/params/TlvBuffer;->getByteArray()[B

    move-result-object p0

    return-object p0
.end method
