.class public final Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/service/proto/Blefilter$BleConfig$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

.field public static final FAST_PAIR_CACHE_EXPIRE_TIME_SEC_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SCREEN_ON_FIELD_NUMBER:I = 0x2

.field public static final START_SCAN_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private fastPairCacheExpireTimeSec_:J

.field private screenOn_:Z

.field private startScan_:Z


# direct methods
.method static bridge synthetic -$$Nest$msetScreenOn(Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->setScreenOn(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 5927
    new-instance v0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

    invoke-direct {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;-><init>()V

    .line 5930
    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

    .line 5931
    const-class v1, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 5454
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Lcom/android/server/nearby/service/proto/Blefilter$BleConfig$Builder;
    .registers 1

    .line 5688
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig$Builder;

    return-object v0
.end method

.method private setScreenOn(Z)V
    .registers 3

    .line 5545
    iget v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->bitField0_:I

    .line 5546
    iput-boolean p1, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->screenOn_:Z

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 5875
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_54

    .line 5920
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 5913
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 5898
    :pswitch_13
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 5900
    const-class p1, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

    monitor-enter p1

    .line 5901
    :try_start_1a
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 5903
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 5906
    sput-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 5908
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

    .line 5895
    :pswitch_2f
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

    return-object p0

    .line 5883
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "startScan_"

    const-string p2, "screenOn_"

    const-string p3, "fastPairCacheExpireTimeSec_"

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 5889
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u1007\u0000\u0002\u1007\u0001\u0003\u1003\u0002"

    .line 5892
    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 5880
    :pswitch_47
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig$Builder;-><init>(Lcom/android/server/nearby/service/proto/Blefilter-IA;)V

    return-object p0

    .line 5877
    :pswitch_4d
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_4d
        :pswitch_47
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method
