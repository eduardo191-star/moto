.class public final Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "VulkanMemoryConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final TRACK_DEVICE_MEMORY_USAGE_FIELD_NUMBER:I = 0x2

.field public static final TRACK_DRIVER_MEMORY_USAGE_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private trackDeviceMemoryUsage_:Z

.field private trackDriverMemoryUsage_:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;->DEFAULT_INSTANCE:Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 421
    new-instance v0, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;

    invoke-direct {v0}, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;-><init>()V

    .line 424
    sput-object v0, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;->DEFAULT_INSTANCE:Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;

    .line 425
    const-class v1, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 61
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 370
    sget-object p0, Lperfetto/protos/VulkanMemoryConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 414
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 408
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 393
    :pswitch_19
    sget-object p0, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 395
    const-class p1, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;

    monitor-enter p1

    .line 396
    :try_start_20
    sget-object p0, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 398
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;->DEFAULT_INSTANCE:Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 401
    sput-object p0, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 403
    :cond_30
    :goto_30
    monitor-exit p1

    goto :goto_34

    :goto_32
    monitor-exit p1
    :try_end_33
    .catchall {:try_start_20 .. :try_end_33} :catchall_2e

    throw p0

    :cond_34
    :goto_34
    return-object p0

    .line 390
    :pswitch_35
    sget-object p0, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;->DEFAULT_INSTANCE:Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;

    return-object p0

    .line 378
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "trackDriverMemoryUsage_"

    const-string p2, "trackDeviceMemoryUsage_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 383
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u1007\u0000\u0002\u1007\u0001"

    .line 386
    sget-object p2, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;->DEFAULT_INSTANCE:Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 375
    :pswitch_4b
    new-instance p0, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig$Builder;-><init>(Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig$Builder-IA;)V

    return-object p0

    .line 372
    :pswitch_51
    new-instance p0, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;

    invoke-direct {p0}, Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_58
    .packed-switch 0x1
        :pswitch_51
        :pswitch_4b
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
