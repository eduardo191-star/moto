.class public final Lcom/android/server/art/proto/PackageDexUseProto;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "PackageDexUseProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/proto/PackageDexUseProto$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/art/proto/PackageDexUseProto;

.field public static final OWNING_PACKAGE_NAME_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PRIMARY_DEX_USE_FIELD_NUMBER:I = 0x2

.field public static final SECONDARY_DEX_USE_FIELD_NUMBER:I = 0x3


# instance fields
.field private owningPackageName_:Ljava/lang/String;

.field private primaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private secondaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$maddPrimaryDexUse(Lcom/android/server/art/proto/PackageDexUseProto;Lcom/android/server/art/proto/PrimaryDexUseProto;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PackageDexUseProto;->addPrimaryDexUse(Lcom/android/server/art/proto/PrimaryDexUseProto;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddSecondaryDexUse(Lcom/android/server/art/proto/PackageDexUseProto;Lcom/android/server/art/proto/SecondaryDexUseProto;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PackageDexUseProto;->addSecondaryDexUse(Lcom/android/server/art/proto/SecondaryDexUseProto;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetOwningPackageName(Lcom/android/server/art/proto/PackageDexUseProto;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PackageDexUseProto;->setOwningPackageName(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/PackageDexUseProto;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/proto/PackageDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PackageDexUseProto;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 712
    new-instance v0, Lcom/android/server/art/proto/PackageDexUseProto;

    invoke-direct {v0}, Lcom/android/server/art/proto/PackageDexUseProto;-><init>()V

    .line 715
    sput-object v0, Lcom/android/server/art/proto/PackageDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PackageDexUseProto;

    .line 716
    const-class v1, Lcom/android/server/art/proto/PackageDexUseProto;

    invoke-static {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 15
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 16
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->owningPackageName_:Ljava/lang/String;

    .line 17
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->primaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    .line 18
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->secondaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addPrimaryDexUse(Lcom/android/server/art/proto/PrimaryDexUseProto;)V
    .registers 2

    .line 148
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 149
    invoke-direct {p0}, Lcom/android/server/art/proto/PackageDexUseProto;->ensurePrimaryDexUseIsMutable()V

    .line 150
    iget-object p0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->primaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private addSecondaryDexUse(Lcom/android/server/art/proto/SecondaryDexUseProto;)V
    .registers 2

    .line 245
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 246
    invoke-direct {p0}, Lcom/android/server/art/proto/PackageDexUseProto;->ensureSecondaryDexUseIsMutable()V

    .line 247
    iget-object p0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->secondaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensurePrimaryDexUseIsMutable()V
    .registers 3

    .line 126
    iget-object v0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->primaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    .line 127
    invoke-interface {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 129
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->primaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method private ensureSecondaryDexUseIsMutable()V
    .registers 3

    .line 223
    iget-object v0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->secondaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    .line 224
    invoke-interface {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 226
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->secondaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/art/proto/PackageDexUseProto;
    .registers 1

    .line 721
    sget-object v0, Lcom/android/server/art/proto/PackageDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PackageDexUseProto;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/art/proto/PackageDexUseProto$Builder;
    .registers 1

    .line 359
    sget-object v0, Lcom/android/server/art/proto/PackageDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PackageDexUseProto;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/PackageDexUseProto$Builder;

    return-object v0
.end method

.method private setOwningPackageName(Ljava/lang/String;)V
    .registers 2

    .line 58
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    iput-object p1, p0, Lcom/android/server/art/proto/PackageDexUseProto;->owningPackageName_:Ljava/lang/String;

    return-void
.end method

.method private setOwningPackageNameBytes(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 2

    .line 83
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->checkByteStringIsUtf8(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    .line 84
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/proto/PackageDexUseProto;->owningPackageName_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 659
    sget-object p0, Lcom/android/server/art/proto/PackageDexUseProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5c

    .line 705
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 699
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 684
    :pswitch_19
    sget-object p0, Lcom/android/server/art/proto/PackageDexUseProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 686
    const-class p1, Lcom/android/server/art/proto/PackageDexUseProto;

    monitor-enter p1

    .line 687
    :try_start_20
    sget-object p0, Lcom/android/server/art/proto/PackageDexUseProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 689
    new-instance p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/art/proto/PackageDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PackageDexUseProto;

    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 692
    sput-object p0, Lcom/android/server/art/proto/PackageDexUseProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 694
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

    .line 681
    :pswitch_35
    sget-object p0, Lcom/android/server/art/proto/PackageDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PackageDexUseProto;

    return-object p0

    .line 667
    :pswitch_38
    const-string p0, "owningPackageName_"

    const-string p1, "primaryDexUse_"

    const-class p2, Lcom/android/server/art/proto/PrimaryDexUseProto;

    const-string p3, "secondaryDexUse_"

    const-class v0, Lcom/android/server/art/proto/SecondaryDexUseProto;

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 674
    const-string p1, "\u0000\u0003\u0000\u0000\u0001\u0003\u0003\u0000\u0002\u0000\u0001\u0208\u0002\u001b\u0003\u001b"

    .line 677
    sget-object p2, Lcom/android/server/art/proto/PackageDexUseProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PackageDexUseProto;

    invoke-static {p2, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 664
    :pswitch_4f
    new-instance p0, Lcom/android/server/art/proto/PackageDexUseProto$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PackageDexUseProto$Builder;-><init>(Lcom/android/server/art/proto/PackageDexUseProto-IA;)V

    return-object p0

    .line 661
    :pswitch_55
    new-instance p0, Lcom/android/server/art/proto/PackageDexUseProto;

    invoke-direct {p0}, Lcom/android/server/art/proto/PackageDexUseProto;-><init>()V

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

.method public getOwningPackageName()Ljava/lang/String;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->owningPackageName_:Ljava/lang/String;

    return-object p0
.end method

.method public getOwningPackageNameBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 1

    .line 45
    iget-object p0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->owningPackageName_:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public getPrimaryDexUseCount()I
    .registers 1

    .line 109
    iget-object p0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->primaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getPrimaryDexUseList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/art/proto/PrimaryDexUseProto;",
            ">;"
        }
    .end annotation

    .line 95
    iget-object p0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->primaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getPrimaryDexUseOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 102
    iget-object p0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->primaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getSecondaryDexUseCount()I
    .registers 1

    .line 206
    iget-object p0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->secondaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getSecondaryDexUseList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/art/proto/SecondaryDexUseProto;",
            ">;"
        }
    .end annotation

    .line 192
    iget-object p0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->secondaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getSecondaryDexUseOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 199
    iget-object p0, p0, Lcom/android/server/art/proto/PackageDexUseProto;->secondaryDexUse_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method
