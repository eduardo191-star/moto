.class public final Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "PixelModemConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;

.field public static final EVENT_GROUP_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PIGWEED_HASH_ALLOW_LIST_FIELD_NUMBER:I = 0x2

.field public static final PIGWEED_HASH_DENY_LIST_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private eventGroup_:I

.field private pigweedHashAllowList_:Lcom/google/protobuf/Internal$LongList;

.field private pigweedHashDenyList_:Lcom/google/protobuf/Internal$LongList;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 834
    new-instance v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;

    invoke-direct {v0}, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;-><init>()V

    .line 837
    sput-object v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;

    .line 838
    const-class v1, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 96
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 97
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyLongList()Lcom/google/protobuf/Internal$LongList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;->pigweedHashAllowList_:Lcom/google/protobuf/Internal$LongList;

    .line 98
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyLongList()Lcom/google/protobuf/Internal$LongList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;->pigweedHashDenyList_:Lcom/google/protobuf/Internal$LongList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 781
    sget-object p0, Lperfetto/protos/PixelModemConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5e

    .line 827
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 821
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 806
    :pswitch_19
    sget-object p0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 808
    const-class p1, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;

    monitor-enter p1

    .line 809
    :try_start_20
    sget-object p0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 811
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 814
    sput-object p0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 816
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

    .line 803
    :pswitch_35
    sget-object p0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;

    return-object p0

    .line 789
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "eventGroup_"

    .line 792
    invoke-static {}, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object p2

    const-string p3, "pigweedHashAllowList_"

    const-string v0, "pigweedHashDenyList_"

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 796
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0002\u0000\u0001\u100c\u0000\u0002\u0014\u0003\u0014"

    .line 799
    sget-object p2, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 786
    :pswitch_51
    new-instance p0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$Builder;-><init>(Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$Builder-IA;)V

    return-object p0

    .line 783
    :pswitch_57
    new-instance p0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;

    invoke-direct {p0}, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_57
        :pswitch_51
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
