.class public final Lcom/android/server/nearby/service/proto/Blefilter$DataElement;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

.field public static final KEY_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final VALUE_FIELD_NUMBER:I = 0x2

.field public static final VALUE_LENGTH_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private key_:I

.field private valueLength_:I

.field private value_:Landroid/net/connectivity/com/google/protobuf/ByteString;


# direct methods
.method static bridge synthetic -$$Nest$msetKey(Lcom/android/server/nearby/service/proto/Blefilter$DataElement;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->setKey(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetValue(Lcom/android/server/nearby/service/proto/Blefilter$DataElement;Landroid/net/connectivity/com/google/protobuf/ByteString;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->setValue(Landroid/net/connectivity/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetValueLength(Lcom/android/server/nearby/service/proto/Blefilter$DataElement;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->setValueLength(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/nearby/service/proto/Blefilter$DataElement;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1555
    new-instance v0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    invoke-direct {v0}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;-><init>()V

    .line 1558
    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    .line 1559
    const-class v1, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 1047
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 1048
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/ByteString;->EMPTY:Landroid/net/connectivity/com/google/protobuf/ByteString;

    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->value_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-void
.end method

.method public static newBuilder()Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;
    .registers 1

    .line 1368
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;

    return-object v0
.end method

.method private setKey(I)V
    .registers 3

    .line 1211
    iget v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->bitField0_:I

    .line 1212
    iput p1, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->key_:I

    return-void
.end method

.method private setValue(Landroid/net/connectivity/com/google/protobuf/ByteString;)V
    .registers 3

    .line 1245
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1246
    iget v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->bitField0_:I

    .line 1247
    iput-object p1, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->value_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-void
.end method

.method private setValueLength(I)V
    .registers 3

    .line 1280
    iget v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->bitField0_:I

    .line 1281
    iput p1, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->valueLength_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1503
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_54

    .line 1548
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 1541
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1526
    :pswitch_13
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 1528
    const-class p1, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    monitor-enter p1

    .line 1529
    :try_start_1a
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 1531
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 1534
    sput-object p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 1536
    :cond_2a
    :goto_2a
    monitor-exit p1

    return-object p0

    :goto_2c
    monitor-exit p1
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_28

    throw p0

    :cond_2e
    return-object p0

    .line 1523
    :pswitch_2f
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    return-object p0

    .line 1511
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "key_"

    const-string p2, "value_"

    const-string p3, "valueLength_"

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 1517
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u100a\u0001\u0003\u100b\u0002"

    .line 1520
    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1508
    :pswitch_47
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;-><init>(Lcom/android/server/nearby/service/proto/Blefilter-IA;)V

    return-object p0

    .line 1505
    :pswitch_4d
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;-><init>()V

    return-object p0

    nop

    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_4d
        :pswitch_47
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getKey()I
    .registers 1

    .line 1204
    iget p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->key_:I

    return p0
.end method

.method public getValue()Landroid/net/connectivity/com/google/protobuf/ByteString;
    .registers 1

    .line 1238
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->value_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-object p0
.end method

.method public getValueLength()I
    .registers 1

    .line 1273
    iget p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->valueLength_:I

    return p0
.end method

.method public hasValueLength()Z
    .registers 1

    .line 1265
    iget p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->bitField0_:I

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
