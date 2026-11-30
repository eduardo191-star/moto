.class abstract synthetic Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;
.super Ljava/lang/Object;
.source "CertificateTransparencyLoggerImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 98
    invoke-static {}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->values()[Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;->$SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I

    :try_start_9
    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->HTTP_ERROR:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;->$SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->LOG_LIST_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;->$SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;->$SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_NOT_ALLOWED:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;->$SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_NOT_FOUND:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;->$SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    :try_start_49
    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;->$SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_NOT_FOUND:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_54
    .catch Ljava/lang/NoSuchFieldError; {:try_start_49 .. :try_end_54} :catch_54

    :catch_54
    :try_start_54
    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;->$SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_VERIFICATION_FAILED:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_60
    .catch Ljava/lang/NoSuchFieldError; {:try_start_54 .. :try_end_60} :catch_60

    :catch_60
    :try_start_60
    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;->$SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SUCCESS:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_6c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_60 .. :try_end_6c} :catch_6c

    :catch_6c
    :try_start_6c
    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;->$SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->UNABLE_TO_READ_FILE:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_78
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6c .. :try_end_78} :catch_78

    :catch_78
    :try_start_78
    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;->$SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->VERSION_ALREADY_EXISTS:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_84
    .catch Ljava/lang/NoSuchFieldError; {:try_start_78 .. :try_end_84} :catch_84

    :catch_84
    :try_start_84
    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;->$SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->UNKNOWN_STATE:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_90
    .catch Ljava/lang/NoSuchFieldError; {:try_start_84 .. :try_end_90} :catch_90

    :catch_90
    return-void
.end method
