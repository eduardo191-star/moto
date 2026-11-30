.class public final Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "RateLimiterRecordsWrapper.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

.field public static final ENTRIES_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser;


# instance fields
.field private entries_:Lcom/google/protobuf/Internal$ProtobufList;

.field private memoizedIsInitialized:B


# direct methods
.method static bridge synthetic -$$Nest$maddEntries(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->addEntries(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;
    .registers 1

    .line 0
    sget-object v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 827
    new-instance v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    invoke-direct {v0}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;-><init>()V

    .line 830
    sput-object v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    .line 831
    const-class v1, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    const/4 v0, 0x2

    .line 771
    iput-byte v0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->memoizedIsInitialized:B

    .line 43
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->entries_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addEntries(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;)V
    .registers 2

    .line 536
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 537
    invoke-direct {p0}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->ensureEntriesIsMutable()V

    .line 538
    iget-object p0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->entries_:Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureEntriesIsMutable()V
    .registers 3

    .line 516
    iget-object v0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->entries_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 517
    invoke-interface {v0}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 519
    invoke-static {v0}, Lcom/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/google/protobuf/Internal$ProtobufList;)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->entries_:Lcom/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static getDefaultInstance()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;
    .registers 1

    .line 836
    sget-object v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    return-object v0
.end method

.method public static newBuilder()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Builder;
    .registers 1

    .line 647
    sget-object v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Builder;

    return-object v0
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 777
    sget-object p3, Landroid/os/RateLimiterRecordsWrapper$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, p3, p1

    const/4 p3, 0x0

    packed-switch p1, :pswitch_data_5e

    .line 820
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    if-nez p2, :cond_16

    const/4 p1, 0x0

    goto :goto_17

    :cond_16
    const/4 p1, 0x1

    :goto_17
    int-to-byte p1, p1

    .line 816
    iput-byte p1, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->memoizedIsInitialized:B

    return-object p3

    .line 813
    :pswitch_1b
    iget-byte p0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->memoizedIsInitialized:B

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 798
    :pswitch_22
    sget-object p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_3d

    .line 800
    const-class p1, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    monitor-enter p1

    .line 801
    :try_start_29
    sget-object p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_39

    .line 803
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 806
    sput-object p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_39

    :catchall_37
    move-exception p0

    goto :goto_3b

    .line 808
    :cond_39
    :goto_39
    monitor-exit p1

    goto :goto_3d

    :goto_3b
    monitor-exit p1
    :try_end_3c
    .catchall {:try_start_29 .. :try_end_3c} :catchall_37

    throw p0

    :cond_3d
    :goto_3d
    return-object p0

    .line 795
    :pswitch_3e
    sget-object p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    return-object p0

    .line 785
    :pswitch_41
    const-string p0, "entries_"

    const-class p1, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 789
    const-string p1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0001\u0001\u041b"

    .line 791
    sget-object p2, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 782
    :pswitch_52
    new-instance p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Builder;

    invoke-direct {p0, p3}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Builder;-><init>(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Builder-IA;)V

    return-object p0

    .line 779
    :pswitch_58
    new-instance p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    invoke-direct {p0}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;-><init>()V

    return-object p0

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_58
        :pswitch_52
        :pswitch_41
        :pswitch_3e
        :pswitch_22
        :pswitch_1b
        :pswitch_12
    .end packed-switch
.end method

.method public getEntries(I)Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;
    .registers 2

    .line 506
    iget-object p0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->entries_:Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    return-object p0
.end method

.method public getEntriesCount()I
    .registers 1

    .line 499
    iget-object p0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->entries_:Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
