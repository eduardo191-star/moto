.class public final Landroid/os/RateLimiterRecordsWrapper;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "RateLimiterRecordsWrapper.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final RECORDS_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private memoizedIsInitialized:B

.field private records_:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;


# direct methods
.method static bridge synthetic -$$Nest$msetRecords(Landroid/os/RateLimiterRecordsWrapper;Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/os/RateLimiterRecordsWrapper;->setRecords(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/os/RateLimiterRecordsWrapper;
    .registers 1

    .line 0
    sget-object v0, Landroid/os/RateLimiterRecordsWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1093
    new-instance v0, Landroid/os/RateLimiterRecordsWrapper;

    invoke-direct {v0}, Landroid/os/RateLimiterRecordsWrapper;-><init>()V

    .line 1096
    sput-object v0, Landroid/os/RateLimiterRecordsWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper;

    .line 1097
    const-class v1, Landroid/os/RateLimiterRecordsWrapper;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    const/4 v0, 0x2

    .line 1037
    iput-byte v0, p0, Landroid/os/RateLimiterRecordsWrapper;->memoizedIsInitialized:B

    return-void
.end method

.method public static newBuilder()Landroid/os/RateLimiterRecordsWrapper$Builder;
    .registers 1

    .line 968
    sget-object v0, Landroid/os/RateLimiterRecordsWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/os/RateLimiterRecordsWrapper$Builder;

    return-object v0
.end method

.method public static parseFrom([B)Landroid/os/RateLimiterRecordsWrapper;
    .registers 2

    .line 921
    sget-object v0, Landroid/os/RateLimiterRecordsWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;[B)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Landroid/os/RateLimiterRecordsWrapper;

    return-object p0
.end method

.method private setRecords(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;)V
    .registers 2

    .line 867
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 868
    iput-object p1, p0, Landroid/os/RateLimiterRecordsWrapper;->records_:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    .line 869
    iget p1, p0, Landroid/os/RateLimiterRecordsWrapper;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Landroid/os/RateLimiterRecordsWrapper;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1043
    sget-object p3, Landroid/os/RateLimiterRecordsWrapper$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, p3, p1

    const/4 p3, 0x0

    packed-switch p1, :pswitch_data_5e

    .line 1086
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

    .line 1082
    iput-byte p1, p0, Landroid/os/RateLimiterRecordsWrapper;->memoizedIsInitialized:B

    return-object p3

    .line 1079
    :pswitch_1b
    iget-byte p0, p0, Landroid/os/RateLimiterRecordsWrapper;->memoizedIsInitialized:B

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1064
    :pswitch_22
    sget-object p0, Landroid/os/RateLimiterRecordsWrapper;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_3d

    .line 1066
    const-class p1, Landroid/os/RateLimiterRecordsWrapper;

    monitor-enter p1

    .line 1067
    :try_start_29
    sget-object p0, Landroid/os/RateLimiterRecordsWrapper;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_39

    .line 1069
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/os/RateLimiterRecordsWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 1072
    sput-object p0, Landroid/os/RateLimiterRecordsWrapper;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_39

    :catchall_37
    move-exception p0

    goto :goto_3b

    .line 1074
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

    .line 1061
    :pswitch_3e
    sget-object p0, Landroid/os/RateLimiterRecordsWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper;

    return-object p0

    .line 1051
    :pswitch_41
    const-string p0, "bitField0_"

    const-string p1, "records_"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 1055
    const-string p1, "\u0001\u0001\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u0001\u0001\u1509\u0000"

    .line 1057
    sget-object p2, Landroid/os/RateLimiterRecordsWrapper;->DEFAULT_INSTANCE:Landroid/os/RateLimiterRecordsWrapper;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1048
    :pswitch_52
    new-instance p0, Landroid/os/RateLimiterRecordsWrapper$Builder;

    invoke-direct {p0, p3}, Landroid/os/RateLimiterRecordsWrapper$Builder;-><init>(Landroid/os/RateLimiterRecordsWrapper$Builder-IA;)V

    return-object p0

    .line 1045
    :pswitch_58
    new-instance p0, Landroid/os/RateLimiterRecordsWrapper;

    invoke-direct {p0}, Landroid/os/RateLimiterRecordsWrapper;-><init>()V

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

.method public getRecords()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;
    .registers 1

    .line 861
    iget-object p0, p0, Landroid/os/RateLimiterRecordsWrapper;->records_:Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    if-nez p0, :cond_8

    invoke-static {}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->getDefaultInstance()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    move-result-object p0

    :cond_8
    return-object p0
.end method
