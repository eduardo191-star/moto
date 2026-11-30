.class public final Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "AndroidPolledStateConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final POLL_MS_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private pollMs_:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 328
    new-instance v0, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;

    invoke-direct {v0}, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;-><init>()V

    .line 331
    sput-object v0, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;

    .line 332
    const-class v1, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 279
    sget-object p0, Lperfetto/protos/AndroidPolledStateConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 321
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 315
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 300
    :pswitch_19
    sget-object p0, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 302
    const-class p1, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;

    monitor-enter p1

    .line 303
    :try_start_20
    sget-object p0, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 305
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 308
    sput-object p0, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 310
    :cond_30
    :goto_30
    monitor-exit p1

    goto :goto_34

    :goto_32
    monitor-exit p1
    :try_end_33
    .catchall {:try_start_20 .. :try_end_33} :catchall_2e

    throw p0

    :cond_34
    :goto_34
    return-object p0

    .line 297
    :pswitch_35
    sget-object p0, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;

    return-object p0

    .line 287
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "pollMs_"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 291
    const-string p1, "\u0001\u0001\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u0000\u0001\u100b\u0000"

    .line 293
    sget-object p2, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 284
    :pswitch_49
    new-instance p0, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig$Builder;-><init>(Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig$Builder-IA;)V

    return-object p0

    .line 281
    :pswitch_4f
    new-instance p0, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;

    invoke-direct {p0}, Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;-><init>()V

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
