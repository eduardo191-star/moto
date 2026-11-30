.class public final Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "AndroidSystemPropertyConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final POLL_MS_FIELD_NUMBER:I = 0x1

.field public static final PROPERTY_NAME_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private pollMs_:I

.field private propertyName_:Lcom/google/protobuf/Internal$ProtobufList;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 626
    new-instance v0, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;

    invoke-direct {v0}, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;-><init>()V

    .line 629
    sput-object v0, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;

    .line 630
    const-class v1, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 91
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 92
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;->propertyName_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 575
    sget-object p0, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 619
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 613
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 598
    :pswitch_19
    sget-object p0, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 600
    const-class p1, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;

    monitor-enter p1

    .line 601
    :try_start_20
    sget-object p0, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 603
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 606
    sput-object p0, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 608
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

    .line 595
    :pswitch_35
    sget-object p0, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;

    return-object p0

    .line 583
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "pollMs_"

    const-string p2, "propertyName_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 588
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0001\u0000\u0001\u100b\u0000\u0002\u001a"

    .line 591
    sget-object p2, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 580
    :pswitch_4b
    new-instance p0, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig$Builder;-><init>(Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig$Builder-IA;)V

    return-object p0

    .line 577
    :pswitch_51
    new-instance p0, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;

    invoke-direct {p0}, Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;-><init>()V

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
