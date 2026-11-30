.class public final Lcom/android/server/art/proto/BatchDexoptParamsProto;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "BatchDexoptParamsProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/art/proto/BatchDexoptParamsProto;

.field public static final DEXOPT_PARAMS_FIELD_NUMBER:I = 0x2

.field public static final PACKAGE_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private bitField0_:I

.field private dexoptParams_:Lcom/android/server/art/proto/DexoptParamsProto;

.field private package_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$maddAllPackage(Lcom/android/server/art/proto/BatchDexoptParamsProto;Ljava/lang/Iterable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/BatchDexoptParamsProto;->addAllPackage(Ljava/lang/Iterable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDexoptParams(Lcom/android/server/art/proto/BatchDexoptParamsProto;Lcom/android/server/art/proto/DexoptParamsProto;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/BatchDexoptParamsProto;->setDexoptParams(Lcom/android/server/art/proto/DexoptParamsProto;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/BatchDexoptParamsProto;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/BatchDexoptParamsProto;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 584
    new-instance v0, Lcom/android/server/art/proto/BatchDexoptParamsProto;

    invoke-direct {v0}, Lcom/android/server/art/proto/BatchDexoptParamsProto;-><init>()V

    .line 587
    sput-object v0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/BatchDexoptParamsProto;

    .line 588
    const-class v1, Lcom/android/server/art/proto/BatchDexoptParamsProto;

    invoke-static {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 22
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 23
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->package_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addAllPackage(Ljava/lang/Iterable;)V
    .registers 2

    .line 128
    invoke-direct {p0}, Lcom/android/server/art/proto/BatchDexoptParamsProto;->ensurePackageIsMutable()V

    .line 129
    iget-object p0, p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->package_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-static {p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    return-void
.end method

.method private ensurePackageIsMutable()V
    .registers 3

    .line 81
    iget-object v0, p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->package_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    .line 82
    invoke-interface {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 84
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->package_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/art/proto/BatchDexoptParamsProto;
    .registers 1

    .line 593
    sget-object v0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/BatchDexoptParamsProto;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;
    .registers 1

    .line 300
    sget-object v0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/BatchDexoptParamsProto;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;

    return-object v0
.end method

.method public static parseFrom([B)Lcom/android/server/art/proto/BatchDexoptParamsProto;
    .registers 2

    .line 251
    sget-object v0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/BatchDexoptParamsProto;

    invoke-static {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;[B)Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;

    return-object p0
.end method

.method private setDexoptParams(Lcom/android/server/art/proto/DexoptParamsProto;)V
    .registers 2

    .line 189
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 190
    iput-object p1, p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->dexoptParams_:Lcom/android/server/art/proto/DexoptParamsProto;

    .line 191
    iget p1, p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 533
    sget-object p0, Lcom/android/server/art/proto/BatchDexoptParamsProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 577
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 571
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 556
    :pswitch_19
    sget-object p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 558
    const-class p1, Lcom/android/server/art/proto/BatchDexoptParamsProto;

    monitor-enter p1

    .line 559
    :try_start_20
    sget-object p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 561
    new-instance p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/art/proto/BatchDexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/BatchDexoptParamsProto;

    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 564
    sput-object p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 566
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

    .line 553
    :pswitch_35
    sget-object p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/BatchDexoptParamsProto;

    return-object p0

    .line 541
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "package_"

    const-string p2, "dexoptParams_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 546
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0001\u0000\u0001\u001a\u0002\u1009\u0000"

    .line 549
    sget-object p2, Lcom/android/server/art/proto/BatchDexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/BatchDexoptParamsProto;

    invoke-static {p2, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 538
    :pswitch_4b
    new-instance p0, Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;-><init>(Lcom/android/server/art/proto/BatchDexoptParamsProto-IA;)V

    return-object p0

    .line 535
    :pswitch_51
    new-instance p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;

    invoke-direct {p0}, Lcom/android/server/art/proto/BatchDexoptParamsProto;-><init>()V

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

.method public getDexoptParams()Lcom/android/server/art/proto/DexoptParamsProto;
    .registers 1

    .line 178
    iget-object p0, p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->dexoptParams_:Lcom/android/server/art/proto/DexoptParamsProto;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/art/proto/DexoptParamsProto;->getDefaultInstance()Lcom/android/server/art/proto/DexoptParamsProto;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getPackageCount()I
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->package_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getPackageList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object p0, p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->package_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public hasDexoptParams()Z
    .registers 2

    .line 167
    iget p0, p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method
