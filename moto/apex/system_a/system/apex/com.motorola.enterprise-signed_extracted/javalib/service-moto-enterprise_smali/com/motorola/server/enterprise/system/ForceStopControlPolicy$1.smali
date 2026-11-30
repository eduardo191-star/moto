.class abstract synthetic Lcom/motorola/server/enterprise/system/ForceStopControlPolicy$1;
.super Ljava/lang/Object;
.source "ForceStopControlPolicy.java"


# static fields
.field static final synthetic $SwitchMap$com$motorola$server$enterprise$a11n$A11nInfo$CALLING_TYPE:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 51
    invoke-static {}, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->values()[Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy$1;->$SwitchMap$com$motorola$server$enterprise$a11n$A11nInfo$CALLING_TYPE:[I

    :try_start_9
    sget-object v1, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->DO:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy$1;->$SwitchMap$com$motorola$server$enterprise$a11n$A11nInfo$CALLING_TYPE:[I

    sget-object v1, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->COPE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy$1;->$SwitchMap$com$motorola$server$enterprise$a11n$A11nInfo$CALLING_TYPE:[I

    sget-object v1, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->BYOD:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method
