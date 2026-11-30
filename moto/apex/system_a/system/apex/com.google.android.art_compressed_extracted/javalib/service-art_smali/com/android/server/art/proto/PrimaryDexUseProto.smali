.class public final Lcom/android/server/art/proto/PrimaryDexUseProto;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "PrimaryDexUseProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseProto;

.field public static final DEX_FILE_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final RECORD_FIELD_NUMBER:I = 0x2


# instance fields
.field private dexFile_:Ljava/lang/String;

.field private record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$maddRecord(Lcom/android/server/art/proto/PrimaryDexUseProto;Lcom/android/server/art/proto/PrimaryDexUseRecordProto;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PrimaryDexUseProto;->addRecord(Lcom/android/server/art/proto/PrimaryDexUseRecordProto;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDexFile(Lcom/android/server/art/proto/PrimaryDexUseProto;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PrimaryDexUseProto;->setDexFile(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/PrimaryDexUseProto;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/proto/PrimaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseProto;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 510
    new-instance v0, Lcom/android/server/art/proto/PrimaryDexUseProto;

    invoke-direct {v0}, Lcom/android/server/art/proto/PrimaryDexUseProto;-><init>()V

    .line 513
    sput-object v0, Lcom/android/server/art/proto/PrimaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseProto;

    .line 514
    const-class v1, Lcom/android/server/art/proto/PrimaryDexUseProto;

    invoke-static {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 15
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 16
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->dexFile_:Ljava/lang/String;

    .line 17
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addRecord(Lcom/android/server/art/proto/PrimaryDexUseRecordProto;)V
    .registers 2

    .line 147
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 148
    invoke-direct {p0}, Lcom/android/server/art/proto/PrimaryDexUseProto;->ensureRecordIsMutable()V

    .line 149
    iget-object p0, p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureRecordIsMutable()V
    .registers 3

    .line 125
    iget-object v0, p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    .line 126
    invoke-interface {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 128
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/art/proto/PrimaryDexUseProto;
    .registers 1

    .line 519
    sget-object v0, Lcom/android/server/art/proto/PrimaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseProto;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;
    .registers 1

    .line 261
    sget-object v0, Lcom/android/server/art/proto/PrimaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseProto;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;

    return-object v0
.end method

.method private setDexFile(Ljava/lang/String;)V
    .registers 2

    .line 57
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    iput-object p1, p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->dexFile_:Ljava/lang/String;

    return-void
.end method

.method private setDexFileBytes(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 2

    .line 82
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->checkByteStringIsUtf8(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    .line 83
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->dexFile_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 459
    sget-object p0, Lcom/android/server/art/proto/PrimaryDexUseProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 503
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 497
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 482
    :pswitch_19
    sget-object p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 484
    const-class p1, Lcom/android/server/art/proto/PrimaryDexUseProto;

    monitor-enter p1

    .line 485
    :try_start_20
    sget-object p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 487
    new-instance p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/art/proto/PrimaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseProto;

    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 490
    sput-object p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 492
    :cond_30
    :goto_30
    monitor-exit p1

    return-object p0

    :goto_32
    monitor-exit p1
    :try_end_33
    .catchall {:try_start_20 .. :try_end_33} :catchall_2e

    throw p0

    :cond_34
    return-object p0

    .line 479
    :pswitch_35
    sget-object p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseProto;

    return-object p0

    .line 467
    :pswitch_38
    const-string p0, "dexFile_"

    const-string p1, "record_"

    const-class p2, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 472
    const-string p1, "\u0000\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0001\u0000\u0001\u0208\u0002\u001b"

    .line 475
    sget-object p2, Lcom/android/server/art/proto/PrimaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseProto;

    invoke-static {p2, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 464
    :pswitch_4b
    new-instance p0, Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;-><init>(Lcom/android/server/art/proto/PrimaryDexUseProto-IA;)V

    return-object p0

    .line 461
    :pswitch_51
    new-instance p0, Lcom/android/server/art/proto/PrimaryDexUseProto;

    invoke-direct {p0}, Lcom/android/server/art/proto/PrimaryDexUseProto;-><init>()V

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

.method public getDexFile()Ljava/lang/String;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->dexFile_:Ljava/lang/String;

    return-object p0
.end method

.method public getDexFileBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->dexFile_:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public getRecordCount()I
    .registers 1

    .line 108
    iget-object p0, p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getRecordList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/art/proto/PrimaryDexUseRecordProto;",
            ">;"
        }
    .end annotation

    .line 94
    iget-object p0, p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getRecordOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 101
    iget-object p0, p0, Lcom/android/server/art/proto/PrimaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method
