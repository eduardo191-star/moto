.class public final Lcom/android/server/art/proto/Int32Value;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "Int32Value.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/proto/Int32Value$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/art/proto/Int32Value;

.field private static volatile PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final VALUE_FIELD_NUMBER:I = 0x1


# instance fields
.field private value_:I


# direct methods
.method static bridge synthetic -$$Nest$msetValue(Lcom/android/server/art/proto/Int32Value;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/Int32Value;->setValue(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/Int32Value;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/proto/Int32Value;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/Int32Value;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 233
    new-instance v0, Lcom/android/server/art/proto/Int32Value;

    invoke-direct {v0}, Lcom/android/server/art/proto/Int32Value;-><init>()V

    .line 236
    sput-object v0, Lcom/android/server/art/proto/Int32Value;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/Int32Value;

    .line 237
    const-class v1, Lcom/android/server/art/proto/Int32Value;

    invoke-static {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/art/proto/Int32Value;
    .registers 1

    .line 242
    sget-object v0, Lcom/android/server/art/proto/Int32Value;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/Int32Value;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/art/proto/Int32Value$Builder;
    .registers 1

    .line 125
    sget-object v0, Lcom/android/server/art/proto/Int32Value;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/Int32Value;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/Int32Value$Builder;

    return-object v0
.end method

.method private setValue(I)V
    .registers 2

    .line 38
    iput p1, p0, Lcom/android/server/art/proto/Int32Value;->value_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 185
    sget-object p0, Lcom/android/server/art/proto/Int32Value$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_54

    .line 226
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 220
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 205
    :pswitch_19
    sget-object p0, Lcom/android/server/art/proto/Int32Value;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 207
    const-class p1, Lcom/android/server/art/proto/Int32Value;

    monitor-enter p1

    .line 208
    :try_start_20
    sget-object p0, Lcom/android/server/art/proto/Int32Value;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 210
    new-instance p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/art/proto/Int32Value;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/Int32Value;

    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 213
    sput-object p0, Lcom/android/server/art/proto/Int32Value;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 215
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

    .line 202
    :pswitch_35
    sget-object p0, Lcom/android/server/art/proto/Int32Value;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/Int32Value;

    return-object p0

    .line 193
    :pswitch_38
    const-string p0, "value_"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 196
    const-string p1, "\u0000\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0000\u0000\u0001\u0004"

    .line 198
    sget-object p2, Lcom/android/server/art/proto/Int32Value;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/Int32Value;

    invoke-static {p2, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 190
    :pswitch_47
    new-instance p0, Lcom/android/server/art/proto/Int32Value$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/art/proto/Int32Value$Builder;-><init>(Lcom/android/server/art/proto/Int32Value-IA;)V

    return-object p0

    .line 187
    :pswitch_4d
    new-instance p0, Lcom/android/server/art/proto/Int32Value;

    invoke-direct {p0}, Lcom/android/server/art/proto/Int32Value;-><init>()V

    return-object p0

    nop

    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_4d
        :pswitch_47
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method

.method public getValue()I
    .registers 1

    .line 30
    iget p0, p0, Lcom/android/server/art/proto/Int32Value;->value_:I

    return p0
.end method
