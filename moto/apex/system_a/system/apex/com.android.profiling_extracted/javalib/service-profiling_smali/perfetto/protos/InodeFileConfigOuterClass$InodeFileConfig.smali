.class public final Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "InodeFileConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;

.field public static final DO_NOT_SCAN_FIELD_NUMBER:I = 0x4

.field public static final MOUNT_POINT_MAPPING_FIELD_NUMBER:I = 0x6

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final SCAN_BATCH_SIZE_FIELD_NUMBER:I = 0x3

.field public static final SCAN_DELAY_MS_FIELD_NUMBER:I = 0x2

.field public static final SCAN_INTERVAL_MS_FIELD_NUMBER:I = 0x1

.field public static final SCAN_MOUNT_POINTS_FIELD_NUMBER:I = 0x5


# instance fields
.field private bitField0_:I

.field private doNotScan_:Z

.field private mountPointMapping_:Lcom/google/protobuf/Internal$ProtobufList;

.field private scanBatchSize_:I

.field private scanDelayMs_:I

.field private scanIntervalMs_:I

.field private scanMountPoints_:Lcom/google/protobuf/Internal$ProtobufList;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;->DEFAULT_INSTANCE:Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1855
    new-instance v0, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;

    invoke-direct {v0}, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;-><init>()V

    .line 1858
    sput-object v0, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;->DEFAULT_INSTANCE:Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;

    .line 1859
    const-class v1, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 173
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 174
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;->scanMountPoints_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 175
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;->mountPointMapping_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    .line 1799
    sget-object p0, Lperfetto/protos/InodeFileConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_62

    .line 1848
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 1842
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1827
    :pswitch_19
    sget-object p0, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 1829
    const-class p1, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;

    monitor-enter p1

    .line 1830
    :try_start_20
    sget-object p0, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 1832
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;->DEFAULT_INSTANCE:Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 1835
    sput-object p0, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 1837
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

    .line 1824
    :pswitch_35
    sget-object p0, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;->DEFAULT_INSTANCE:Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;

    return-object p0

    .line 1807
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "scanIntervalMs_"

    const-string v2, "scanDelayMs_"

    const-string v3, "scanBatchSize_"

    const-string v4, "doNotScan_"

    const-string v5, "scanMountPoints_"

    const-string v6, "mountPointMapping_"

    const-class v7, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig$MountPointMappingEntry;

    filled-new-array/range {v0 .. v7}, [Ljava/lang/Object;

    move-result-object p0

    .line 1817
    const-string p1, "\u0001\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0002\u0000\u0001\u100b\u0000\u0002\u100b\u0001\u0003\u100b\u0002\u0004\u1007\u0003\u0005\u001a\u0006\u001b"

    .line 1820
    sget-object p2, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;->DEFAULT_INSTANCE:Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1804
    :pswitch_55
    new-instance p0, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig$Builder;-><init>(Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig$Builder-IA;)V

    return-object p0

    .line 1801
    :pswitch_5b
    new-instance p0, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;

    invoke-direct {p0}, Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_62
    .packed-switch 0x1
        :pswitch_5b
        :pswitch_55
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
