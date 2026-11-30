.class public final Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;
    }
.end annotation


# static fields
.field public static final CERTIFICATE_FIELD_NUMBER:I = 0x8

.field public static final DATA_ELEMENT_FIELD_NUMBER:I = 0x9

.field private static final DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

.field public static final DISTANCE_M_FIELD_NUMBER:I = 0x7

.field public static final ID_FIELD_NUMBER:I = 0x1

.field public static final INTENT_FIELD_NUMBER:I = 0x6

.field public static final LATENCY_MS_FIELD_NUMBER:I = 0x2

.field public static final MAC_ADDRESS_FIELD_NUMBER:I = 0x4

.field public static final MAC_MASK_FIELD_NUMBER:I = 0x5

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final UUID_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private certificate_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private dataElement_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private distanceM_:F

.field private id_:I

.field private intent_:I

.field private latencyMs_:I

.field private macAddress_:Landroid/net/connectivity/com/google/protobuf/ByteString;

.field private macMask_:Landroid/net/connectivity/com/google/protobuf/ByteString;

.field private uuid_:I


# direct methods
.method static bridge synthetic -$$Nest$maddCertificate(Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->addCertificate(Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddDataElement(Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;Lcom/android/server/nearby/service/proto/Blefilter$DataElement;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->addDataElement(Lcom/android/server/nearby/service/proto/Blefilter$DataElement;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetIntent(Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->setIntent(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 3199
    new-instance v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    invoke-direct {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;-><init>()V

    .line 3202
    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    .line 3203
    const-class v1, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 1765
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 1766
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/ByteString;->EMPTY:Landroid/net/connectivity/com/google/protobuf/ByteString;

    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->macAddress_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    .line 1767
    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->macMask_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    .line 1768
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->certificate_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    .line 1769
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->dataElement_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addCertificate(Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;)V
    .registers 2

    .line 2192
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2193
    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->ensureCertificateIsMutable()V

    .line 2194
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->certificate_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private addDataElement(Lcom/android/server/nearby/service/proto/Blefilter$DataElement;)V
    .registers 2

    .line 2333
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2334
    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->ensureDataElementIsMutable()V

    .line 2335
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->dataElement_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureCertificateIsMutable()V
    .registers 3

    .line 2162
    iget-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->certificate_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    .line 2163
    invoke-interface {v0}, Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 2165
    invoke-static {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;)Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->certificate_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method private ensureDataElementIsMutable()V
    .registers 3

    .line 2303
    iget-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->dataElement_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    .line 2304
    invoke-interface {v0}, Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 2306
    invoke-static {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;)Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->dataElement_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;
    .registers 1

    .line 2463
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;

    return-object v0
.end method

.method private setIntent(I)V
    .registers 3

    .line 2030
    iget v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->bitField0_:I

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->bitField0_:I

    .line 2031
    iput p1, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->intent_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    .line 3138
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_64

    .line 3192
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 3185
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 3170
    :pswitch_13
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 3172
    const-class p1, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    monitor-enter p1

    .line 3173
    :try_start_1a
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 3175
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 3178
    sput-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 3180
    :cond_2b
    :goto_2b
    monitor-exit p1

    return-object p0

    :goto_2d
    monitor-exit p1
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_28

    throw p0

    :cond_2f
    return-object p0

    .line 3167
    :pswitch_30
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    return-object p0

    .line 3146
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "id_"

    const-string v2, "latencyMs_"

    const-string v3, "uuid_"

    const-string v4, "macAddress_"

    const-string v5, "macMask_"

    const-string v6, "intent_"

    const-string v7, "distanceM_"

    const-string v8, "certificate_"

    const-class v9, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    const-string v10, "dataElement_"

    const-class v11, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    filled-new-array/range {v0 .. v11}, [Ljava/lang/Object;

    move-result-object p0

    .line 3160
    const-string p1, "\u0001\t\u0000\u0001\u0001\t\t\u0000\u0002\u0000\u0001\u100b\u0000\u0002\u100b\u0001\u0003\u100b\u0002\u0004\u100a\u0003\u0005\u100a\u0004\u0006\u100b\u0005\u0007\u1001\u0006\u0008\u001b\t\u001b"

    .line 3164
    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 3143
    :pswitch_58
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;-><init>(Lcom/android/server/nearby/service/proto/Blefilter-IA;)V

    return-object p0

    .line 3140
    :pswitch_5e
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;-><init>()V

    return-object p0

    :pswitch_data_64
    .packed-switch 0x1
        :pswitch_5e
        :pswitch_58
        :pswitch_33
        :pswitch_30
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method
