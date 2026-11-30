.class public final Lcom/android/server/sdksandbox/proto/Services$AllowedService;
.super Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
.source "Services.java"

# interfaces
.implements Lcom/android/sdksandbox/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/proto/Services$AllowedService$Builder;
    }
.end annotation


# static fields
.field public static final ACTION_FIELD_NUMBER:I = 0x1

.field public static final COMPONENTCLASSNAME_FIELD_NUMBER:I = 0x3

.field public static final COMPONENTPACKAGENAME_FIELD_NUMBER:I = 0x4

.field private static final DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedService;

.field public static final PACKAGENAME_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/android/sdksandbox/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/sdksandbox/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private action_:Ljava/lang/String;

.field private componentClassName_:Ljava/lang/String;

.field private componentPackageName_:Ljava/lang/String;

.field private packageName_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/sdksandbox/proto/Services$AllowedService;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedService;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1631
    new-instance v0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;

    invoke-direct {v0}, Lcom/android/server/sdksandbox/proto/Services$AllowedService;-><init>()V

    .line 1634
    sput-object v0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedService;

    .line 1635
    const-class v1, Lcom/android/server/sdksandbox/proto/Services$AllowedService;

    invoke-static {v1, v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 921
    invoke-direct {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;-><init>()V

    .line 922
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->action_:Ljava/lang/String;

    .line 923
    iput-object v0, p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->packageName_:Ljava/lang/String;

    .line 924
    iput-object v0, p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->componentClassName_:Ljava/lang/String;

    .line 925
    iput-object v0, p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->componentPackageName_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1579
    sget-object p0, Lcom/android/server/sdksandbox/proto/Services$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5a

    .line 1624
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 1618
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1603
    :pswitch_19
    sget-object p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    if-nez p0, :cond_34

    .line 1605
    const-class p1, Lcom/android/server/sdksandbox/proto/Services$AllowedService;

    monitor-enter p1

    .line 1606
    :try_start_20
    sget-object p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    if-nez p0, :cond_30

    .line 1608
    new-instance p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedService;

    invoke-direct {p0, p2}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    .line 1611
    sput-object p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 1613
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

    .line 1600
    :pswitch_35
    sget-object p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedService;

    return-object p0

    .line 1587
    :pswitch_38
    const-string p0, "action_"

    const-string p1, "packageName_"

    const-string p2, "componentClassName_"

    const-string p3, "componentPackageName_"

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 1593
    const-string p1, "\u0000\u0004\u0000\u0000\u0001\u0004\u0004\u0000\u0000\u0000\u0001\u0208\u0002\u0208\u0003\u0208\u0004\u0208"

    .line 1596
    sget-object p2, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedService;

    invoke-static {p2, p1, p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/sdksandbox/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1584
    :pswitch_4d
    new-instance p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/proto/Services$AllowedService$Builder;-><init>(Lcom/android/server/sdksandbox/proto/Services-IA;)V

    return-object p0

    .line 1581
    :pswitch_53
    new-instance p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;

    invoke-direct {p0}, Lcom/android/server/sdksandbox/proto/Services$AllowedService;-><init>()V

    return-object p0

    nop

    :pswitch_data_5a
    .packed-switch 0x1
        :pswitch_53
        :pswitch_4d
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method

.method public getAction()Ljava/lang/String;
    .registers 1

    .line 939
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->action_:Ljava/lang/String;

    return-object p0
.end method

.method public getComponentClassName()Ljava/lang/String;
    .registers 1

    .line 1075
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->componentClassName_:Ljava/lang/String;

    return-object p0
.end method

.method public getComponentPackageName()Ljava/lang/String;
    .registers 1

    .line 1143
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->componentPackageName_:Ljava/lang/String;

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 1

    .line 1007
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->packageName_:Ljava/lang/String;

    return-object p0
.end method
