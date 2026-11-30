.class synthetic Lcom/android/commands/uinput/JsonStyleParser$1;
.super Ljava/lang/Object;
.source "JsonStyleParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/commands/uinput/JsonStyleParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$android$util$JsonToken:[I

.field static final synthetic $SwitchMap$com$android$commands$uinput$Event$UinputControlCode:[I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 248
    invoke-static {}, Lcom/android/commands/uinput/Event$UinputControlCode;->values()[Lcom/android/commands/uinput/Event$UinputControlCode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$com$android$commands$uinput$Event$UinputControlCode:[I

    const/4 v0, 0x1

    :try_start_a
    sget-object v1, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$com$android$commands$uinput$Event$UinputControlCode:[I

    sget-object v2, Lcom/android/commands/uinput/Event$UinputControlCode;->UI_SET_EVBIT:Lcom/android/commands/uinput/Event$UinputControlCode;

    invoke-virtual {v2}, Lcom/android/commands/uinput/Event$UinputControlCode;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_14} :catch_15

    goto :goto_16

    :catch_15
    move-exception v1

    :goto_16
    const/4 v1, 0x2

    :try_start_17
    sget-object v2, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$com$android$commands$uinput$Event$UinputControlCode:[I

    sget-object v3, Lcom/android/commands/uinput/Event$UinputControlCode;->UI_SET_KEYBIT:Lcom/android/commands/uinput/Event$UinputControlCode;

    invoke-virtual {v3}, Lcom/android/commands/uinput/Event$UinputControlCode;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_17 .. :try_end_21} :catch_22

    goto :goto_23

    :catch_22
    move-exception v2

    :goto_23
    :try_start_23
    sget-object v2, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$com$android$commands$uinput$Event$UinputControlCode:[I

    sget-object v3, Lcom/android/commands/uinput/Event$UinputControlCode;->UI_SET_RELBIT:Lcom/android/commands/uinput/Event$UinputControlCode;

    invoke-virtual {v3}, Lcom/android/commands/uinput/Event$UinputControlCode;->ordinal()I

    move-result v3

    const/4 v4, 0x3

    aput v4, v2, v3
    :try_end_2e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_23 .. :try_end_2e} :catch_2f

    goto :goto_30

    :catch_2f
    move-exception v2

    :goto_30
    :try_start_30
    sget-object v2, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$com$android$commands$uinput$Event$UinputControlCode:[I

    sget-object v3, Lcom/android/commands/uinput/Event$UinputControlCode;->UI_SET_ABSBIT:Lcom/android/commands/uinput/Event$UinputControlCode;

    invoke-virtual {v3}, Lcom/android/commands/uinput/Event$UinputControlCode;->ordinal()I

    move-result v3

    const/4 v4, 0x4

    aput v4, v2, v3
    :try_end_3b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_3b} :catch_3c

    goto :goto_3d

    :catch_3c
    move-exception v2

    :goto_3d
    :try_start_3d
    sget-object v2, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$com$android$commands$uinput$Event$UinputControlCode:[I

    sget-object v3, Lcom/android/commands/uinput/Event$UinputControlCode;->UI_SET_MSCBIT:Lcom/android/commands/uinput/Event$UinputControlCode;

    invoke-virtual {v3}, Lcom/android/commands/uinput/Event$UinputControlCode;->ordinal()I

    move-result v3

    const/4 v4, 0x5

    aput v4, v2, v3
    :try_end_48
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3d .. :try_end_48} :catch_49

    goto :goto_4a

    :catch_49
    move-exception v2

    :goto_4a
    :try_start_4a
    sget-object v2, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$com$android$commands$uinput$Event$UinputControlCode:[I

    sget-object v3, Lcom/android/commands/uinput/Event$UinputControlCode;->UI_SET_LEDBIT:Lcom/android/commands/uinput/Event$UinputControlCode;

    invoke-virtual {v3}, Lcom/android/commands/uinput/Event$UinputControlCode;->ordinal()I

    move-result v3

    const/4 v4, 0x6

    aput v4, v2, v3
    :try_end_55
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4a .. :try_end_55} :catch_56

    goto :goto_57

    :catch_56
    move-exception v2

    :goto_57
    :try_start_57
    sget-object v2, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$com$android$commands$uinput$Event$UinputControlCode:[I

    sget-object v3, Lcom/android/commands/uinput/Event$UinputControlCode;->UI_SET_SNDBIT:Lcom/android/commands/uinput/Event$UinputControlCode;

    invoke-virtual {v3}, Lcom/android/commands/uinput/Event$UinputControlCode;->ordinal()I

    move-result v3

    const/4 v4, 0x7

    aput v4, v2, v3
    :try_end_62
    .catch Ljava/lang/NoSuchFieldError; {:try_start_57 .. :try_end_62} :catch_63

    goto :goto_64

    :catch_63
    move-exception v2

    :goto_64
    :try_start_64
    sget-object v2, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$com$android$commands$uinput$Event$UinputControlCode:[I

    sget-object v3, Lcom/android/commands/uinput/Event$UinputControlCode;->UI_SET_FFBIT:Lcom/android/commands/uinput/Event$UinputControlCode;

    invoke-virtual {v3}, Lcom/android/commands/uinput/Event$UinputControlCode;->ordinal()I

    move-result v3

    const/16 v4, 0x8

    aput v4, v2, v3
    :try_end_70
    .catch Ljava/lang/NoSuchFieldError; {:try_start_64 .. :try_end_70} :catch_71

    goto :goto_72

    :catch_71
    move-exception v2

    :goto_72
    :try_start_72
    sget-object v2, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$com$android$commands$uinput$Event$UinputControlCode:[I

    sget-object v3, Lcom/android/commands/uinput/Event$UinputControlCode;->UI_SET_SWBIT:Lcom/android/commands/uinput/Event$UinputControlCode;

    invoke-virtual {v3}, Lcom/android/commands/uinput/Event$UinputControlCode;->ordinal()I

    move-result v3

    const/16 v4, 0x9

    aput v4, v2, v3
    :try_end_7e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_72 .. :try_end_7e} :catch_7f

    goto :goto_80

    :catch_7f
    move-exception v2

    :goto_80
    :try_start_80
    sget-object v2, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$com$android$commands$uinput$Event$UinputControlCode:[I

    sget-object v3, Lcom/android/commands/uinput/Event$UinputControlCode;->UI_SET_PROPBIT:Lcom/android/commands/uinput/Event$UinputControlCode;

    invoke-virtual {v3}, Lcom/android/commands/uinput/Event$UinputControlCode;->ordinal()I

    move-result v3

    const/16 v4, 0xa

    aput v4, v2, v3
    :try_end_8c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_80 .. :try_end_8c} :catch_8d

    goto :goto_8e

    :catch_8d
    move-exception v2

    .line 128
    :goto_8e
    invoke-static {}, Landroid/util/JsonToken;->values()[Landroid/util/JsonToken;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$android$util$JsonToken:[I

    :try_start_97
    sget-object v2, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$android$util$JsonToken:[I

    sget-object v3, Landroid/util/JsonToken;->NUMBER:Landroid/util/JsonToken;

    invoke-virtual {v3}, Landroid/util/JsonToken;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_a1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_97 .. :try_end_a1} :catch_a2

    goto :goto_a3

    :catch_a2
    move-exception v0

    :goto_a3
    :try_start_a3
    sget-object v0, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$android$util$JsonToken:[I

    sget-object v2, Landroid/util/JsonToken;->STRING:Landroid/util/JsonToken;

    invoke-virtual {v2}, Landroid/util/JsonToken;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_ad
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a3 .. :try_end_ad} :catch_ae

    goto :goto_af

    :catch_ae
    move-exception v0

    :goto_af
    return-void
.end method
