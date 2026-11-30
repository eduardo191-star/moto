.class public final Lcom/android/server/sdksandbox/proto/Services$AllowedServices;
.super Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
.source "Services.java"

# interfaces
.implements Lcom/android/sdksandbox/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/proto/Services$AllowedServices$Builder;
    }
.end annotation


# static fields
.field public static final ALLOWED_SERVICES_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

.field private static volatile PARSER:Lcom/android/sdksandbox/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/sdksandbox/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private allowedServices_:Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/sdksandbox/proto/Services$AllowedServices;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 810
    new-instance v0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    invoke-direct {v0}, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;-><init>()V

    .line 813
    sput-object v0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    .line 814
    const-class v1, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    invoke-static {v1, v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 455
    invoke-direct {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;-><init>()V

    .line 456
    invoke-static {}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->allowedServices_:Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/sdksandbox/proto/Services$AllowedServices;
    .registers 1

    .line 819
    sget-object v0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    return-object v0
.end method

.method public static parser()Lcom/android/sdksandbox/protobuf/Parser;
    .registers 1

    .line 825
    sget-object v0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    invoke-virtual {v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->getParserForType()Lcom/android/sdksandbox/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 761
    sget-object p0, Lcom/android/server/sdksandbox/proto/Services$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 803
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 797
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 782
    :pswitch_19
    sget-object p0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    if-nez p0, :cond_34

    .line 784
    const-class p1, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    monitor-enter p1

    .line 785
    :try_start_20
    sget-object p0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    if-nez p0, :cond_30

    .line 787
    new-instance p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    invoke-direct {p0, p2}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    .line 790
    sput-object p0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 792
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

    .line 779
    :pswitch_35
    sget-object p0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    return-object p0

    .line 769
    :pswitch_38
    const-string p0, "allowedServices_"

    const-class p1, Lcom/android/server/sdksandbox/proto/Services$AllowedService;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 773
    const-string p1, "\u0000\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b"

    .line 775
    sget-object p2, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    invoke-static {p2, p1, p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/sdksandbox/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 766
    :pswitch_49
    new-instance p0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/proto/Services$AllowedServices$Builder;-><init>(Lcom/android/server/sdksandbox/proto/Services-IA;)V

    return-object p0

    .line 763
    :pswitch_4f
    new-instance p0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    invoke-direct {p0}, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;-><init>()V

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

.method public getAllowedServices(I)Lcom/android/server/sdksandbox/proto/Services$AllowedService;
    .registers 2

    .line 486
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->allowedServices_:Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/proto/Services$AllowedService;

    return-object p0
.end method

.method public getAllowedServicesCount()I
    .registers 1

    .line 479
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->allowedServices_:Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
