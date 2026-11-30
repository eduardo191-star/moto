.class public final Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "RateLimiterRecordsWrapper.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final COST_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final TIMESTAMP_FIELD_NUMBER:I = 0x3

.field public static final UID_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private cost_:I

.field private memoizedIsInitialized:B

.field private timestamp_:J

.field private uid_:I


# direct methods
.method static bridge synthetic -$$Nest$msetCost(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->setCost(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTimestamp(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->setTimestamp(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUid(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->setUid(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;
    .registers 1

    .line 0
    sget-object v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 459
    new-instance v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    invoke-direct {v0}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;-><init>()V

    .line 462
    sput-object v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    .line 463
    const-class v1, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 90
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    const/4 v0, 0x2

    .line 400
    iput-byte v0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->memoizedIsInitialized:B

    return-void
.end method

.method public static newBuilder()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;
    .registers 1

    .line 270
    sget-object v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;

    return-object v0
.end method

.method private setCost(I)V
    .registers 3

    .line 150
    iget v0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->bitField0_:I

    .line 151
    iput p1, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->cost_:I

    return-void
.end method

.method private setTimestamp(J)V
    .registers 4

    .line 184
    iget v0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->bitField0_:I

    .line 185
    iput-wide p1, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->timestamp_:J

    return-void
.end method

.method private setUid(I)V
    .registers 3

    .line 116
    iget v0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->bitField0_:I

    .line 117
    iput p1, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->uid_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 406
    sget-object p3, Landroid/os/RateLimiterRecordsWrapper$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, p3, p1

    const/4 p3, 0x0

    packed-switch p1, :pswitch_data_62

    .line 452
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

    .line 448
    iput-byte p1, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->memoizedIsInitialized:B

    return-object p3

    .line 445
    :pswitch_1b
    iget-byte p0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->memoizedIsInitialized:B

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 430
    :pswitch_22
    sget-object p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_3d

    .line 432
    const-class p1, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    monitor-enter p1

    .line 433
    :try_start_29
    sget-object p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_39

    .line 435
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 438
    sput-object p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_39

    :catchall_37
    move-exception p0

    goto :goto_3b

    .line 440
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

    .line 427
    :pswitch_3e
    sget-object p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    return-object p0

    .line 414
    :pswitch_41
    const-string p0, "bitField0_"

    const-string p1, "uid_"

    const-string p2, "cost_"

    const-string p3, "timestamp_"

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 420
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0003\u0001\u1504\u0000\u0002\u1504\u0001\u0003\u1502\u0002"

    .line 423
    sget-object p2, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 411
    :pswitch_56
    new-instance p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;

    invoke-direct {p0, p3}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;-><init>(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder-IA;)V

    return-object p0

    .line 408
    :pswitch_5c
    new-instance p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    invoke-direct {p0}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;-><init>()V

    return-object p0

    :pswitch_data_62
    .packed-switch 0x1
        :pswitch_5c
        :pswitch_56
        :pswitch_41
        :pswitch_3e
        :pswitch_22
        :pswitch_1b
        :pswitch_12
    .end packed-switch
.end method

.method public getCost()I
    .registers 1

    .line 143
    iget p0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->cost_:I

    return p0
.end method

.method public getTimestamp()J
    .registers 3

    .line 177
    iget-wide v0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->timestamp_:J

    return-wide v0
.end method

.method public getUid()I
    .registers 1

    .line 109
    iget p0, p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->uid_:I

    return p0
.end method
