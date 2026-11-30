.class public final Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;
.super Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
.source "Verifier.java"

# interfaces
.implements Lcom/android/sdksandbox/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk$Builder;,
        Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk$AllowlistPerTargetSdkDefaultEntryHolder;
    }
.end annotation


# static fields
.field public static final ALLOWLIST_PER_TARGET_SDK_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;

.field private static volatile PARSER:Lcom/android/sdksandbox/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/sdksandbox/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private allowlistPerTargetSdk_:Lcom/android/sdksandbox/protobuf/MapFieldLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/sdksandbox/protobuf/MapFieldLite<",
            "Ljava/lang/Long;",
            "Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 478
    new-instance v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;

    invoke-direct {v0}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;-><init>()V

    .line 481
    sput-object v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;

    .line 482
    const-class v1, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;

    invoke-static {v1, v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 80
    invoke-direct {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;-><init>()V

    .line 95
    invoke-static {}, Lcom/android/sdksandbox/protobuf/MapFieldLite;->emptyMapField()Lcom/android/sdksandbox/protobuf/MapFieldLite;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->allowlistPerTargetSdk_:Lcom/android/sdksandbox/protobuf/MapFieldLite;

    return-void
.end method

.method private internalGetAllowlistPerTargetSdk()Lcom/android/sdksandbox/protobuf/MapFieldLite;
    .registers 1

    .line 98
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->allowlistPerTargetSdk_:Lcom/android/sdksandbox/protobuf/MapFieldLite;

    return-object p0
.end method

.method public static parseFrom([B)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;
    .registers 2

    .line 225
    sget-object v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;

    invoke-static {v0, p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->parseFrom(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;[B)Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;

    return-object p0
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 429
    sget-object p0, Lcom/android/server/sdksandbox/proto/Verifier$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 471
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 465
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 450
    :pswitch_19
    sget-object p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    if-nez p0, :cond_34

    .line 452
    const-class p1, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;

    monitor-enter p1

    .line 453
    :try_start_20
    sget-object p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    if-nez p0, :cond_30

    .line 455
    new-instance p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;

    invoke-direct {p0, p2}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    .line 458
    sput-object p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 460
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

    .line 447
    :pswitch_35
    sget-object p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;

    return-object p0

    .line 437
    :pswitch_38
    const-string p0, "allowlistPerTargetSdk_"

    sget-object p1, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk$AllowlistPerTargetSdkDefaultEntryHolder;->defaultEntry:Lcom/android/sdksandbox/protobuf/MapEntryLite;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 441
    const-string p1, "\u0000\u0001\u0000\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u00012"

    .line 443
    sget-object p2, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;

    invoke-static {p2, p1, p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/sdksandbox/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 434
    :pswitch_49
    new-instance p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk$Builder;-><init>(Lcom/android/server/sdksandbox/proto/Verifier-IA;)V

    return-object p0

    .line 431
    :pswitch_4f
    new-instance p0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;

    invoke-direct {p0}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;-><init>()V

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

.method public getAllowlistPerTargetSdk()Ljava/util/Map;
    .registers 1

    .line 132
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->getAllowlistPerTargetSdkMap()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public getAllowlistPerTargetSdkMap()Ljava/util/Map;
    .registers 1

    .line 145
    invoke-direct {p0}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->internalGetAllowlistPerTargetSdk()Lcom/android/sdksandbox/protobuf/MapFieldLite;

    move-result-object p0

    .line 144
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method
