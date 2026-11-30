.class public final Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "PackagesListConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

.field public static final PACKAGE_NAME_FILTER_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser;


# instance fields
.field private packageNameFilter_:Lcom/google/protobuf/Internal$ProtobufList;


# direct methods
.method static bridge synthetic -$$Nest$maddPackageNameFilter(Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->addPackageNameFilter(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 505
    new-instance v0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    invoke-direct {v0}, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;-><init>()V

    .line 508
    sput-object v0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    .line 509
    const-class v1, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 73
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 74
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->packageNameFilter_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addPackageNameFilter(Ljava/lang/String;)V
    .registers 2

    .line 168
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 169
    invoke-direct {p0}, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->ensurePackageNameFilterIsMutable()V

    .line 170
    iget-object p0, p0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->packageNameFilter_:Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensurePackageNameFilterIsMutable()V
    .registers 3

    .line 135
    iget-object v0, p0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->packageNameFilter_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 136
    invoke-interface {v0}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 138
    invoke-static {v0}, Lcom/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/google/protobuf/Internal$ProtobufList;)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->packageNameFilter_:Lcom/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig$Builder;
    .registers 1

    .line 288
    sget-object v0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig$Builder;

    return-object v0
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 457
    sget-object p0, Lperfetto/protos/PackagesListConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_54

    .line 498
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 492
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 477
    :pswitch_19
    sget-object p0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 479
    const-class p1, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    monitor-enter p1

    .line 480
    :try_start_20
    sget-object p0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 482
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 485
    sput-object p0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 487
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

    .line 474
    :pswitch_35
    sget-object p0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    return-object p0

    .line 465
    :pswitch_38
    const-string p0, "packageNameFilter_"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 468
    const-string p1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001a"

    .line 470
    sget-object p2, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 462
    :pswitch_47
    new-instance p0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig$Builder;-><init>(Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig$Builder-IA;)V

    return-object p0

    .line 459
    :pswitch_4d
    new-instance p0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    invoke-direct {p0}, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_4d
        :pswitch_47
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
