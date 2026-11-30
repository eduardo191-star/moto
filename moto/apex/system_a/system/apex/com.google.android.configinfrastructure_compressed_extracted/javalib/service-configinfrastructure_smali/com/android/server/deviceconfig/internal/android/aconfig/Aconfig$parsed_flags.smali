.class public final Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;
.super Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
.source "Aconfig.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;

.field public static final PARSED_FLAG_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private parsedFlag_:Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 7639
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;-><init>()V

    .line 7642
    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;

    .line 7643
    const-class v1, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;

    invoke-static {v1, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 7284
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;-><init>()V

    .line 7285
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;->parsedFlag_:Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;

    return-void
.end method

.method public static parseFrom([B)Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;
    .registers 2

    .line 7412
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;

    invoke-static {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->parseFrom(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;[B)Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;

    return-object p0
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 7590
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 7632
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 7626
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 7611
    :pswitch_19
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;->PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser;

    if-nez p0, :cond_34

    .line 7613
    const-class p1, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;

    monitor-enter p1

    .line 7614
    :try_start_20
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;->PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser;

    if-nez p0, :cond_30

    .line 7616
    new-instance p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;

    invoke-direct {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;)V

    .line 7619
    sput-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;->PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 7621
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

    .line 7608
    :pswitch_35
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;

    return-object p0

    .line 7598
    :pswitch_38
    const-string p0, "parsedFlag_"

    const-class p1, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 7602
    const-string p1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b"

    .line 7604
    sget-object p2, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;

    invoke-static {p2, p1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 7595
    :pswitch_49
    new-instance p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags$Builder;-><init>(Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig-IA;)V

    return-object p0

    .line 7592
    :pswitch_4f
    new-instance p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;

    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;-><init>()V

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

.method public getParsedFlagList()Ljava/util/List;
    .registers 1

    .line 7294
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;->parsedFlag_:Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;

    return-object p0
.end method
