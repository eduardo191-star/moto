.class public final Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;
.super Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
.source "BroadcastReceiver.java"

# interfaces
.implements Lcom/android/sdksandbox/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists$Builder;,
        Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists$AllowlistPerTargetSdkDefaultEntryHolder;
    }
.end annotation


# static fields
.field public static final ALLOWLIST_PER_TARGET_SDK_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;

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
            "Ljava/lang/Integer;",
            "Lcom/android/server/sdksandbox/proto/BroadcastReceiver$AllowedBroadcastReceivers;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 410
    new-instance v0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;

    invoke-direct {v0}, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;-><init>()V

    .line 413
    sput-object v0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;

    .line 414
    const-class v1, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;

    invoke-static {v1, v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 60
    invoke-direct {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;-><init>()V

    .line 75
    invoke-static {}, Lcom/android/sdksandbox/protobuf/MapFieldLite;->emptyMapField()Lcom/android/sdksandbox/protobuf/MapFieldLite;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->allowlistPerTargetSdk_:Lcom/android/sdksandbox/protobuf/MapFieldLite;

    return-void
.end method

.method private internalGetAllowlistPerTargetSdk()Lcom/android/sdksandbox/protobuf/MapFieldLite;
    .registers 1

    .line 78
    iget-object p0, p0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->allowlistPerTargetSdk_:Lcom/android/sdksandbox/protobuf/MapFieldLite;

    return-object p0
.end method

.method public static parser()Lcom/android/sdksandbox/protobuf/Parser;
    .registers 1

    .line 425
    sget-object v0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;

    invoke-virtual {v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->getParserForType()Lcom/android/sdksandbox/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 361
    sget-object p0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 403
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 397
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 382
    :pswitch_19
    sget-object p0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    if-nez p0, :cond_34

    .line 384
    const-class p1, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;

    monitor-enter p1

    .line 385
    :try_start_20
    sget-object p0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    if-nez p0, :cond_30

    .line 387
    new-instance p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;

    invoke-direct {p0, p2}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    .line 390
    sput-object p0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->PARSER:Lcom/android/sdksandbox/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 392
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

    .line 379
    :pswitch_35
    sget-object p0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;

    return-object p0

    .line 369
    :pswitch_38
    const-string p0, "allowlistPerTargetSdk_"

    sget-object p1, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists$AllowlistPerTargetSdkDefaultEntryHolder;->defaultEntry:Lcom/android/sdksandbox/protobuf/MapEntryLite;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 373
    const-string p1, "\u0000\u0001\u0000\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u00012"

    .line 375
    sget-object p2, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->DEFAULT_INSTANCE:Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;

    invoke-static {p2, p1, p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/sdksandbox/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 366
    :pswitch_49
    new-instance p0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists$Builder;-><init>(Lcom/android/server/sdksandbox/proto/BroadcastReceiver-IA;)V

    return-object p0

    .line 363
    :pswitch_4f
    new-instance p0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;

    invoke-direct {p0}, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;-><init>()V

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

.method public getAllowlistPerTargetSdkMap()Ljava/util/Map;
    .registers 1

    .line 117
    invoke-direct {p0}, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->internalGetAllowlistPerTargetSdk()Lcom/android/sdksandbox/protobuf/MapFieldLite;

    move-result-object p0

    .line 116
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method
