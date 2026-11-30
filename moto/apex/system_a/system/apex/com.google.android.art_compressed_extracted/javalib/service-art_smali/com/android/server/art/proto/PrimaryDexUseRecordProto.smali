.class public final Lcom/android/server/art/proto/PrimaryDexUseRecordProto;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "PrimaryDexUseRecordProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

.field public static final ISOLATED_PROCESS_FIELD_NUMBER:I = 0x2

.field public static final LAST_USED_AT_MS_FIELD_NUMBER:I = 0x3

.field public static final LOADING_PACKAGE_NAME_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private isolatedProcess_:Z

.field private lastUsedAtMs_:J

.field private loadingPackageName_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$msetIsolatedProcess(Lcom/android/server/art/proto/PrimaryDexUseRecordProto;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->setIsolatedProcess(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetLastUsedAtMs(Lcom/android/server/art/proto/PrimaryDexUseRecordProto;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->setLastUsedAtMs(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetLoadingPackageName(Lcom/android/server/art/proto/PrimaryDexUseRecordProto;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->setLoadingPackageName(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/PrimaryDexUseRecordProto;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 442
    new-instance v0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    invoke-direct {v0}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;-><init>()V

    .line 445
    sput-object v0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    .line 446
    const-class v1, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    invoke-static {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 15
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 16
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->loadingPackageName_:Ljava/lang/String;

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/art/proto/PrimaryDexUseRecordProto;
    .registers 1

    .line 451
    sget-object v0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;
    .registers 1

    .line 227
    sget-object v0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;

    return-object v0
.end method

.method private setIsolatedProcess(Z)V
    .registers 2

    .line 110
    iput-boolean p1, p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->isolatedProcess_:Z

    return-void
.end method

.method private setLastUsedAtMs(J)V
    .registers 3

    .line 140
    iput-wide p1, p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->lastUsedAtMs_:J

    return-void
.end method

.method private setLoadingPackageName(Ljava/lang/String;)V
    .registers 2

    .line 56
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 58
    iput-object p1, p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->loadingPackageName_:Ljava/lang/String;

    return-void
.end method

.method private setLoadingPackageNameBytes(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 2

    .line 81
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->checkByteStringIsUtf8(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    .line 82
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->loadingPackageName_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 391
    sget-object p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 435
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 429
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 414
    :pswitch_19
    sget-object p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 416
    const-class p1, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    monitor-enter p1

    .line 417
    :try_start_20
    sget-object p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 419
    new-instance p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 422
    sput-object p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 424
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

    .line 411
    :pswitch_35
    sget-object p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    return-object p0

    .line 399
    :pswitch_38
    const-string p0, "loadingPackageName_"

    const-string p1, "isolatedProcess_"

    const-string p2, "lastUsedAtMs_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 404
    const-string p1, "\u0000\u0003\u0000\u0000\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u0208\u0002\u0007\u0003\u0002"

    .line 407
    sget-object p2, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    invoke-static {p2, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 396
    :pswitch_4b
    new-instance p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;-><init>(Lcom/android/server/art/proto/PrimaryDexUseRecordProto-IA;)V

    return-object p0

    .line 393
    :pswitch_51
    new-instance p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    invoke-direct {p0}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;-><init>()V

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

.method public getIsolatedProcess()Z
    .registers 1

    .line 98
    iget-boolean p0, p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->isolatedProcess_:Z

    return p0
.end method

.method public getLastUsedAtMs()J
    .registers 3

    .line 132
    iget-wide v0, p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->lastUsedAtMs_:J

    return-wide v0
.end method

.method public getLoadingPackageName()Ljava/lang/String;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->loadingPackageName_:Ljava/lang/String;

    return-object p0
.end method

.method public getLoadingPackageNameBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->loadingPackageName_:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method
