.class public final Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;
.super Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
.source "Aconfig.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;,
        Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;,
        Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;

.field private static volatile PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PURPOSE_FIELD_NUMBER:I = 0x1

.field public static final STORAGE_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private purpose_:I

.field private storage_:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 2281
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;-><init>()V

    .line 2284
    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;

    .line 2285
    const-class v1, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;

    invoke-static {v1, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 1743
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 2228
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_60

    .line 2274
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 2268
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 2253
    :pswitch_19
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;->PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser;

    if-nez p0, :cond_34

    .line 2255
    const-class p1, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;

    monitor-enter p1

    .line 2256
    :try_start_20
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;->PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser;

    if-nez p0, :cond_30

    .line 2258
    new-instance p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;

    invoke-direct {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;)V

    .line 2261
    sput-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;->PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 2263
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

    .line 2250
    :pswitch_35
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;

    return-object p0

    .line 2236
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "purpose_"

    .line 2239
    invoke-static {}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->internalGetVerifier()Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    move-result-object p2

    const-string p3, "storage_"

    .line 2241
    invoke-static {}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->internalGetVerifier()Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    move-result-object v0

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 2243
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u180c\u0000\u0002\u180c\u0001"

    .line 2246
    sget-object p2, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;

    invoke-static {p2, p1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 2233
    :pswitch_53
    new-instance p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$Builder;-><init>(Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig-IA;)V

    return-object p0

    .line 2230
    :pswitch_59
    new-instance p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;

    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;-><init>()V

    return-object p0

    nop

    :pswitch_data_60
    .packed-switch 0x1
        :pswitch_59
        :pswitch_53
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
