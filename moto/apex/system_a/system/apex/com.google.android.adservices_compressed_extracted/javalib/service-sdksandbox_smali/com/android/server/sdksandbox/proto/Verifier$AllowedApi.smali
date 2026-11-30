.class public final Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;
.super Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
.source "Verifier.java"

# interfaces
.implements Lcom/android/sdksandbox/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;
    }
.end annotation


# static fields
.field public static final ALLOW_FIELD_NUMBER:I = 0x1

.field public static final CLASS_NAME_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

.field public static final METHOD_NAME_FIELD_NUMBER:I = 0x3

.field public static final PARAMETERS_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Lcom/android/sdksandbox/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/sdksandbox/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final RETURN_TYPE_FIELD_NUMBER:I = 0x5


# instance fields
.field private allow_:Z

.field private className_:Ljava/lang/String;

.field private methodName_:Ljava/lang/String;

.field private parameters_:Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private returnType_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$msetAllow(Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->setAllow(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetClassName(Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->setClassName(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 2019
    new-instance v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    invoke-direct {v0}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;-><init>()V

    .line 2022
    sput-object v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    .line 2023
    const-class v1, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    invoke-static {v1, v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 1049
    invoke-direct {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;-><init>()V

    .line 1050
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->className_:Ljava/lang/String;

    .line 1051
    iput-object v0, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->methodName_:Ljava/lang/String;

    .line 1052
    invoke-static {}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->parameters_:Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;

    .line 1053
    iput-object v0, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->returnType_:Ljava/lang/String;

    return-void
.end method

.method public static newBuilder()Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;
    .registers 1

    .line 1524
    sget-object v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    invoke-virtual {v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    return-object v0
.end method

.method private setAllow(Z)V
    .registers 2

    .line 1079
    iput-boolean p1, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->allow_:Z

    return-void
.end method

.method private setClassName(Ljava/lang/String;)V
    .registers 2

    .line 1134
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1136
    iput-object p1, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->className_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 1966
    sget-object p0, Lcom/android/server/sdksandbox/proto/Verifier$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5c

    .line 2012
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 2006
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1991
    :pswitch_19
    sget-object p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    if-nez p0, :cond_34

    .line 1993
    const-class p1, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    monitor-enter p1

    .line 1994
    :try_start_20
    sget-object p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    if-nez p0, :cond_30

    .line 1996
    new-instance p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    invoke-direct {p0, p2}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    .line 1999
    sput-object p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 2001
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

    .line 1988
    :pswitch_35
    sget-object p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    return-object p0

    .line 1974
    :pswitch_38
    const-string p0, "allow_"

    const-string p1, "className_"

    const-string p2, "methodName_"

    const-string p3, "parameters_"

    const-string v0, "returnType_"

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 1981
    const-string p1, "\u0000\u0005\u0000\u0000\u0001\u0005\u0005\u0000\u0001\u0000\u0001\u0007\u0002\u0208\u0003\u0208\u0004\u021a\u0005\u0208"

    .line 1984
    sget-object p2, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    invoke-static {p2, p1, p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/sdksandbox/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1971
    :pswitch_4f
    new-instance p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;-><init>(Lcom/android/server/sdksandbox/proto/Verifier-IA;)V

    return-object p0

    .line 1968
    :pswitch_55
    new-instance p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    invoke-direct {p0}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;-><init>()V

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

.method public getAllow()Z
    .registers 1

    .line 1067
    iget-boolean p0, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->allow_:Z

    return p0
.end method

.method public getClassName()Ljava/lang/String;
    .registers 1

    .line 1106
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->className_:Ljava/lang/String;

    return-object p0
.end method

.method public getMethodName()Ljava/lang/String;
    .registers 1

    .line 1178
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->methodName_:Ljava/lang/String;

    return-object p0
.end method

.method public getParametersCount()I
    .registers 1

    .line 1260
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->parameters_:Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getParametersList()Ljava/util/List;
    .registers 1

    .line 1247
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->parameters_:Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getReturnType()Ljava/lang/String;
    .registers 1

    .line 1387
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->returnType_:Ljava/lang/String;

    return-object p0
.end method
