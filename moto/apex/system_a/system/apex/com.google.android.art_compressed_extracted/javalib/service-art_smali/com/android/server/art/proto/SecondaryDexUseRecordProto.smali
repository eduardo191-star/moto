.class public final Lcom/android/server/art/proto/SecondaryDexUseRecordProto;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "SecondaryDexUseRecordProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;
    }
.end annotation


# static fields
.field public static final ABI_NAME_FIELD_NUMBER:I = 0x4

.field public static final CLASS_LOADER_CONTEXT_FIELD_NUMBER:I = 0x3

.field private static final DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

.field public static final ISOLATED_PROCESS_FIELD_NUMBER:I = 0x2

.field public static final LAST_USED_AT_MS_FIELD_NUMBER:I = 0x5

.field public static final LOADING_PACKAGE_NAME_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private abiName_:Ljava/lang/String;

.field private classLoaderContext_:Ljava/lang/String;

.field private isolatedProcess_:Z

.field private lastUsedAtMs_:J

.field private loadingPackageName_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$msetAbiName(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->setAbiName(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetClassLoaderContext(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->setClassLoaderContext(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetIsolatedProcess(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->setIsolatedProcess(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetLastUsedAtMs(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->setLastUsedAtMs(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetLoadingPackageName(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->setLoadingPackageName(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/SecondaryDexUseRecordProto;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 640
    new-instance v0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    invoke-direct {v0}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;-><init>()V

    .line 643
    sput-object v0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    .line 644
    const-class v1, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    invoke-static {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 15
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 16
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->loadingPackageName_:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->classLoaderContext_:Ljava/lang/String;

    .line 18
    iput-object v0, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->abiName_:Ljava/lang/String;

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/art/proto/SecondaryDexUseRecordProto;
    .registers 1

    .line 649
    sget-object v0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;
    .registers 1

    .line 325
    sget-object v0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;

    return-object v0
.end method

.method private setAbiName(Ljava/lang/String;)V
    .registers 2

    .line 200
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 202
    iput-object p1, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->abiName_:Ljava/lang/String;

    return-void
.end method

.method private setAbiNameBytes(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 2

    .line 217
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->checkByteStringIsUtf8(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    .line 218
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->abiName_:Ljava/lang/String;

    return-void
.end method

.method private setClassLoaderContext(Ljava/lang/String;)V
    .registers 2

    .line 152
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 154
    iput-object p1, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->classLoaderContext_:Ljava/lang/String;

    return-void
.end method

.method private setClassLoaderContextBytes(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 2

    .line 169
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->checkByteStringIsUtf8(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    .line 170
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->classLoaderContext_:Ljava/lang/String;

    return-void
.end method

.method private setIsolatedProcess(Z)V
    .registers 2

    .line 112
    iput-boolean p1, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->isolatedProcess_:Z

    return-void
.end method

.method private setLastUsedAtMs(J)V
    .registers 3

    .line 238
    iput-wide p1, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->lastUsedAtMs_:J

    return-void
.end method

.method private setLoadingPackageName(Ljava/lang/String;)V
    .registers 2

    .line 58
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    iput-object p1, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->loadingPackageName_:Ljava/lang/String;

    return-void
.end method

.method private setLoadingPackageNameBytes(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 2

    .line 83
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->checkByteStringIsUtf8(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    .line 84
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->loadingPackageName_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 587
    sget-object p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5c

    .line 633
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 627
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 612
    :pswitch_19
    sget-object p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 614
    const-class p1, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    monitor-enter p1

    .line 615
    :try_start_20
    sget-object p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 617
    new-instance p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 620
    sput-object p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 622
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

    .line 609
    :pswitch_35
    sget-object p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    return-object p0

    .line 595
    :pswitch_38
    const-string p0, "loadingPackageName_"

    const-string p1, "isolatedProcess_"

    const-string p2, "classLoaderContext_"

    const-string p3, "abiName_"

    const-string v0, "lastUsedAtMs_"

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 602
    const-string p1, "\u0000\u0005\u0000\u0000\u0001\u0005\u0005\u0000\u0000\u0000\u0001\u0208\u0002\u0007\u0003\u0208\u0004\u0208\u0005\u0002"

    .line 605
    sget-object p2, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    invoke-static {p2, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 592
    :pswitch_4f
    new-instance p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;-><init>(Lcom/android/server/art/proto/SecondaryDexUseRecordProto-IA;)V

    return-object p0

    .line 589
    :pswitch_55
    new-instance p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    invoke-direct {p0}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;-><init>()V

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

.method public getAbiName()Ljava/lang/String;
    .registers 1

    .line 182
    iget-object p0, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->abiName_:Ljava/lang/String;

    return-object p0
.end method

.method public getAbiNameBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 1

    .line 191
    iget-object p0, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->abiName_:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public getClassLoaderContext()Ljava/lang/String;
    .registers 1

    .line 134
    iget-object p0, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->classLoaderContext_:Ljava/lang/String;

    return-object p0
.end method

.method public getClassLoaderContextBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 1

    .line 143
    iget-object p0, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->classLoaderContext_:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public getIsolatedProcess()Z
    .registers 1

    .line 100
    iget-boolean p0, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->isolatedProcess_:Z

    return p0
.end method

.method public getLastUsedAtMs()J
    .registers 3

    .line 230
    iget-wide v0, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->lastUsedAtMs_:J

    return-wide v0
.end method

.method public getLoadingPackageName()Ljava/lang/String;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->loadingPackageName_:Ljava/lang/String;

    return-object p0
.end method

.method public getLoadingPackageNameBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 1

    .line 45
    iget-object p0, p0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->loadingPackageName_:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method
