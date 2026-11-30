.class public final Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;
.super Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
.source "Aconfig.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;

.field private static volatile PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PERMISSION_FIELD_NUMBER:I = 0x3

.field public static final SOURCE_FIELD_NUMBER:I = 0x1

.field public static final STATE_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private permission_:I

.field private source_:Ljava/lang/String;

.field private state_:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 4917
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;-><init>()V

    .line 4920
    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;

    .line 4921
    const-class v1, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;

    invoke-static {v1, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 4451
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;-><init>()V

    .line 4452
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;->source_:Ljava/lang/String;

    const/4 v0, 0x1

    .line 4453
    iput v0, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;->state_:I

    .line 4454
    iput v0, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;->permission_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 4863
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_62

    .line 4910
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 4904
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 4889
    :pswitch_19
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;->PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser;

    if-nez p0, :cond_35

    .line 4891
    const-class p1, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;

    monitor-enter p1

    .line 4892
    :try_start_20
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;->PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser;

    if-nez p0, :cond_31

    .line 4894
    new-instance p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;

    invoke-direct {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;)V

    .line 4897
    sput-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;->PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser;

    goto :goto_31

    :catchall_2e
    move-exception v0

    move-object p0, v0

    goto :goto_33

    .line 4899
    :cond_31
    :goto_31
    monitor-exit p1

    return-object p0

    :goto_33
    monitor-exit p1
    :try_end_34
    .catchall {:try_start_20 .. :try_end_34} :catchall_2e

    throw p0

    :cond_35
    return-object p0

    .line 4886
    :pswitch_36
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;

    return-object p0

    .line 4871
    :pswitch_39
    const-string v0, "bitField0_"

    const-string v1, "source_"

    const-string v2, "state_"

    .line 4875
    invoke-static {}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_state;->internalGetVerifier()Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    move-result-object v3

    const-string v4, "permission_"

    .line 4877
    invoke-static {}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->internalGetVerifier()Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    move-result-object v5

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p0

    .line 4879
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u180c\u0001\u0003\u180c\u0002"

    .line 4882
    sget-object p2, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;

    invoke-static {p2, p1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 4868
    :pswitch_56
    new-instance p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint$Builder;-><init>(Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig-IA;)V

    return-object p0

    .line 4865
    :pswitch_5c
    new-instance p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;

    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;-><init>()V

    return-object p0

    :pswitch_data_62
    .packed-switch 0x1
        :pswitch_5c
        :pswitch_56
        :pswitch_39
        :pswitch_36
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
