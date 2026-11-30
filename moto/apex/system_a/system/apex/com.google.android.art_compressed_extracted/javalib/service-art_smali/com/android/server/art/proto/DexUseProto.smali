.class public final Lcom/android/server/art/proto/DexUseProto;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "DexUseProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/proto/DexUseProto$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexUseProto;

.field public static final PACKAGE_DEX_USE_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private packageDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$maddPackageDexUse(Lcom/android/server/art/proto/DexUseProto;Lcom/android/server/art/proto/PackageDexUseProto;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/DexUseProto;->addPackageDexUse(Lcom/android/server/art/proto/PackageDexUseProto;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/DexUseProto;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/proto/DexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexUseProto;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 382
    new-instance v0, Lcom/android/server/art/proto/DexUseProto;

    invoke-direct {v0}, Lcom/android/server/art/proto/DexUseProto;-><init>()V

    .line 385
    sput-object v0, Lcom/android/server/art/proto/DexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexUseProto;

    .line 386
    const-class v1, Lcom/android/server/art/proto/DexUseProto;

    invoke-static {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 22
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/DexUseProto;->packageDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addPackageDexUse(Lcom/android/server/art/proto/PackageDexUseProto;)V
    .registers 2

    .line 84
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    invoke-direct {p0}, Lcom/android/server/art/proto/DexUseProto;->ensurePackageDexUseIsMutable()V

    .line 86
    iget-object p0, p0, Lcom/android/server/art/proto/DexUseProto;->packageDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensurePackageDexUseIsMutable()V
    .registers 3

    .line 62
    iget-object v0, p0, Lcom/android/server/art/proto/DexUseProto;->packageDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    .line 63
    invoke-interface {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 65
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/DexUseProto;->packageDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/art/proto/DexUseProto;
    .registers 1

    .line 391
    sget-object v0, Lcom/android/server/art/proto/DexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexUseProto;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/art/proto/DexUseProto$Builder;
    .registers 1

    .line 198
    sget-object v0, Lcom/android/server/art/proto/DexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexUseProto;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/DexUseProto$Builder;

    return-object v0
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/android/server/art/proto/DexUseProto;
    .registers 2

    .line 161
    sget-object v0, Lcom/android/server/art/proto/DexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexUseProto;

    invoke-static {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/proto/DexUseProto;

    return-object p0
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 333
    sget-object p0, Lcom/android/server/art/proto/DexUseProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 375
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 369
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 354
    :pswitch_19
    sget-object p0, Lcom/android/server/art/proto/DexUseProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 356
    const-class p1, Lcom/android/server/art/proto/DexUseProto;

    monitor-enter p1

    .line 357
    :try_start_20
    sget-object p0, Lcom/android/server/art/proto/DexUseProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 359
    new-instance p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/art/proto/DexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexUseProto;

    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 362
    sput-object p0, Lcom/android/server/art/proto/DexUseProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 364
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

    .line 351
    :pswitch_35
    sget-object p0, Lcom/android/server/art/proto/DexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexUseProto;

    return-object p0

    .line 341
    :pswitch_38
    const-string p0, "packageDexUse_"

    const-class p1, Lcom/android/server/art/proto/PackageDexUseProto;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 345
    const-string p1, "\u0000\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b"

    .line 347
    sget-object p2, Lcom/android/server/art/proto/DexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexUseProto;

    invoke-static {p2, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 338
    :pswitch_49
    new-instance p0, Lcom/android/server/art/proto/DexUseProto$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/art/proto/DexUseProto$Builder;-><init>(Lcom/android/server/art/proto/DexUseProto-IA;)V

    return-object p0

    .line 335
    :pswitch_4f
    new-instance p0, Lcom/android/server/art/proto/DexUseProto;

    invoke-direct {p0}, Lcom/android/server/art/proto/DexUseProto;-><init>()V

    return-object p0

    nop

    :pswitch_data_56
    .packed-switch 0x1
        :pswitch_4f
        :pswitch_49
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method

.method public getPackageDexUseCount()I
    .registers 1

    .line 45
    iget-object p0, p0, Lcom/android/server/art/proto/DexUseProto;->packageDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getPackageDexUseList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/art/proto/PackageDexUseProto;",
            ">;"
        }
    .end annotation

    .line 31
    iget-object p0, p0, Lcom/android/server/art/proto/DexUseProto;->packageDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getPackageDexUseOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object p0, p0, Lcom/android/server/art/proto/DexUseProto;->packageDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method
