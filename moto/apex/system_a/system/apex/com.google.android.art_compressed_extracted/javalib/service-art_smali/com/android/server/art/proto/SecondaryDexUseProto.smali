.class public final Lcom/android/server/art/proto/SecondaryDexUseProto;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "SecondaryDexUseProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseProto;

.field public static final DEX_FILE_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final RECORD_FIELD_NUMBER:I = 0x3

.field public static final USER_ID_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private dexFile_:Ljava/lang/String;

.field private record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private userId_:Lcom/android/server/art/proto/Int32Value;


# direct methods
.method static bridge synthetic -$$Nest$maddRecord(Lcom/android/server/art/proto/SecondaryDexUseProto;Lcom/android/server/art/proto/SecondaryDexUseRecordProto;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/SecondaryDexUseProto;->addRecord(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDexFile(Lcom/android/server/art/proto/SecondaryDexUseProto;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/SecondaryDexUseProto;->setDexFile(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUserId(Lcom/android/server/art/proto/SecondaryDexUseProto;Lcom/android/server/art/proto/Int32Value;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/SecondaryDexUseProto;->setUserId(Lcom/android/server/art/proto/Int32Value;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/SecondaryDexUseProto;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/proto/SecondaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseProto;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 651
    new-instance v0, Lcom/android/server/art/proto/SecondaryDexUseProto;

    invoke-direct {v0}, Lcom/android/server/art/proto/SecondaryDexUseProto;-><init>()V

    .line 654
    sput-object v0, Lcom/android/server/art/proto/SecondaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseProto;

    .line 655
    const-class v1, Lcom/android/server/art/proto/SecondaryDexUseProto;

    invoke-static {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 15
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 16
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->dexFile_:Ljava/lang/String;

    .line 17
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addRecord(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;)V
    .registers 2

    .line 215
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 216
    invoke-direct {p0}, Lcom/android/server/art/proto/SecondaryDexUseProto;->ensureRecordIsMutable()V

    .line 217
    iget-object p0, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureRecordIsMutable()V
    .registers 3

    .line 193
    iget-object v0, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    .line 194
    invoke-interface {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 196
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/art/proto/SecondaryDexUseProto;
    .registers 1

    .line 660
    sget-object v0, Lcom/android/server/art/proto/SecondaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseProto;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;
    .registers 1

    .line 329
    sget-object v0, Lcom/android/server/art/proto/SecondaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseProto;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;

    return-object v0
.end method

.method private setDexFile(Ljava/lang/String;)V
    .registers 2

    .line 58
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    iput-object p1, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->dexFile_:Ljava/lang/String;

    return-void
.end method

.method private setDexFileBytes(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 2

    .line 83
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->checkByteStringIsUtf8(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    .line 84
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->dexFile_:Ljava/lang/String;

    return-void
.end method

.method private setUserId(Lcom/android/server/art/proto/Int32Value;)V
    .registers 2

    .line 121
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 122
    iput-object p1, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->userId_:Lcom/android/server/art/proto/Int32Value;

    .line 123
    iget p1, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 598
    sget-object p0, Lcom/android/server/art/proto/SecondaryDexUseProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5c

    .line 644
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 638
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 623
    :pswitch_19
    sget-object p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 625
    const-class p1, Lcom/android/server/art/proto/SecondaryDexUseProto;

    monitor-enter p1

    .line 626
    :try_start_20
    sget-object p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 628
    new-instance p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/art/proto/SecondaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseProto;

    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 631
    sput-object p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 633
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

    .line 620
    :pswitch_35
    sget-object p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseProto;

    return-object p0

    .line 606
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "dexFile_"

    const-string p2, "userId_"

    const-string p3, "record_"

    const-class v0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 613
    const-string p1, "\u0000\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0001\u0000\u0001\u0208\u0002\u1009\u0000\u0003\u001b"

    .line 616
    sget-object p2, Lcom/android/server/art/proto/SecondaryDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseProto;

    invoke-static {p2, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 603
    :pswitch_4f
    new-instance p0, Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;-><init>(Lcom/android/server/art/proto/SecondaryDexUseProto-IA;)V

    return-object p0

    .line 600
    :pswitch_55
    new-instance p0, Lcom/android/server/art/proto/SecondaryDexUseProto;

    invoke-direct {p0}, Lcom/android/server/art/proto/SecondaryDexUseProto;-><init>()V

    return-object p0

    nop

    :pswitch_data_5c
    .packed-switch 0x1
        :pswitch_55
        :pswitch_4f
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method

.method public getDexFile()Ljava/lang/String;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->dexFile_:Ljava/lang/String;

    return-object p0
.end method

.method public getDexFileBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 1

    .line 45
    iget-object p0, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->dexFile_:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public getRecordCount()I
    .registers 1

    .line 176
    iget-object p0, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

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
            "Lcom/android/server/art/proto/SecondaryDexUseRecordProto;",
            ">;"
        }
    .end annotation

    .line 162
    iget-object p0, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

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

    .line 169
    iget-object p0, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->record_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getUserId()Lcom/android/server/art/proto/Int32Value;
    .registers 1

    .line 110
    iget-object p0, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->userId_:Lcom/android/server/art/proto/Int32Value;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/art/proto/Int32Value;->getDefaultInstance()Lcom/android/server/art/proto/Int32Value;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public hasUserId()Z
    .registers 2

    .line 99
    iget p0, p0, Lcom/android/server/art/proto/SecondaryDexUseProto;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method
