.class public final Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "SatelliteAccessInfo.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

.field public static final OPTIN_UID_COUNT_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private bitField0_:I

.field private optinUidCount_:I


# direct methods
.method static bridge synthetic -$$Nest$msetOptinUidCount(Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->setOptinUidCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 291
    new-instance v0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;-><init>()V

    .line 294
    sput-object v0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    .line 295
    const-class v1, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static getDefaultInstance()Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;
    .registers 1

    .line 300
    sget-object v0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    return-object v0
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo$Builder;
    .registers 1

    .line 155
    sget-object v0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo$Builder;

    return-object v0
.end method

.method private setOptinUidCount(I)V
    .registers 3

    .line 63
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->bitField0_:I

    .line 64
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->optinUidCount_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 242
    sget-object p0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_50

    .line 284
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 277
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 262
    :pswitch_13
    sget-object p0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 264
    const-class p1, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    monitor-enter p1

    .line 265
    :try_start_1a
    sget-object p0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 267
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 270
    sput-object p0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 272
    :cond_2a
    :goto_2a
    monitor-exit p1

    return-object p0

    :goto_2c
    monitor-exit p1
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_28

    throw p0

    :cond_2e
    return-object p0

    .line 259
    :pswitch_2f
    sget-object p0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    return-object p0

    .line 250
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "optinUidCount_"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 254
    const-string p1, "\u0001\u0001\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u0000\u0001\u1004\u0000"

    .line 256
    sget-object p2, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 247
    :pswitch_43
    new-instance p0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo$Builder;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo$Builder;-><init>(Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo-IA;)V

    return-object p0

    .line 244
    :pswitch_49
    new-instance p0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;-><init>()V

    return-object p0

    nop

    :pswitch_data_50
    .packed-switch 0x1
        :pswitch_49
        :pswitch_43
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method
