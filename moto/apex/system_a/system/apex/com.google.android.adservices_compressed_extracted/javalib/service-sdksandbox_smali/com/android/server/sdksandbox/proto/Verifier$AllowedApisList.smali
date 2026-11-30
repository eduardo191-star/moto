.class public final Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;
.super Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
.source "Verifier.java"

# interfaces
.implements Lcom/android/sdksandbox/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList$Builder;
    }
.end annotation


# static fields
.field public static final ALLOWED_APIS_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;

.field private static volatile PARSER:Lcom/android/sdksandbox/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/sdksandbox/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private allowedApis_:Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 878
    new-instance v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;

    invoke-direct {v0}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;-><init>()V

    .line 881
    sput-object v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;

    .line 882
    const-class v1, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;

    invoke-static {v1, v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 523
    invoke-direct {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;-><init>()V

    .line 524
    invoke-static {}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;->allowedApis_:Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;
    .registers 1

    .line 887
    sget-object v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;

    return-object v0
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 829
    sget-object p0, Lcom/android/server/sdksandbox/proto/Verifier$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 871
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 865
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 850
    :pswitch_19
    sget-object p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    if-nez p0, :cond_34

    .line 852
    const-class p1, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;

    monitor-enter p1

    .line 853
    :try_start_20
    sget-object p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    if-nez p0, :cond_30

    .line 855
    new-instance p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;

    invoke-direct {p0, p2}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    .line 858
    sput-object p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 860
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

    .line 847
    :pswitch_35
    sget-object p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;

    return-object p0

    .line 837
    :pswitch_38
    const-string p0, "allowedApis_"

    const-class p1, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 841
    const-string p1, "\u0000\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b"

    .line 843
    sget-object p2, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;

    invoke-static {p2, p1, p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/sdksandbox/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 834
    :pswitch_49
    new-instance p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList$Builder;-><init>(Lcom/android/server/sdksandbox/proto/Verifier-IA;)V

    return-object p0

    .line 831
    :pswitch_4f
    new-instance p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;

    invoke-direct {p0}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;-><init>()V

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

.method public getAllowedApisList()Ljava/util/List;
    .registers 1

    .line 533
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;->allowedApis_:Lcom/android/sdksandbox/protobuf/Internal$ProtobufList;

    return-object p0
.end method
