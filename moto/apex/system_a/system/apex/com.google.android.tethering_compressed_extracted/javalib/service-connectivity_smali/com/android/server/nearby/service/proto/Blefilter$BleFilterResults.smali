.class public final Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final RESULT_FIELD_NUMBER:I = 0x1


# instance fields
.field private result_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 5364
    new-instance v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;

    invoke-direct {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;-><init>()V

    .line 5367
    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;

    .line 5368
    const-class v1, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 5009
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 5010
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;->result_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method public static parseFrom([B)Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;
    .registers 2

    .line 5137
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;[B)Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;

    return-object p0
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 5315
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_50

    .line 5357
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 5350
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 5335
    :pswitch_13
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 5337
    const-class p1, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;

    monitor-enter p1

    .line 5338
    :try_start_1a
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 5340
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 5343
    sput-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 5345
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

    .line 5332
    :pswitch_2f
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;

    return-object p0

    .line 5323
    :pswitch_32
    const-string p0, "result_"

    const-class p1, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 5327
    const-string p1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b"

    .line 5329
    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 5320
    :pswitch_43
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults$Builder;-><init>(Lcom/android/server/nearby/service/proto/Blefilter-IA;)V

    return-object p0

    .line 5317
    :pswitch_49
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;

    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;-><init>()V

    return-object p0

    nop

    :pswitch_data_50
    .packed-switch 0x1
        :pswitch_49
        :pswitch_43
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getResultList()Ljava/util/List;
    .registers 1

    .line 5019
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;->result_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method
