.class public final Lcom/android/server/art/proto/DexMetadataConfig;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "DexMetadataConfig.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/proto/DexMetadataConfig$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexMetadataConfig;

.field public static final ENABLE_EMBEDDED_PROFILE_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private bitField0_:I

.field private enableEmbeddedProfile_:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/DexMetadataConfig;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/proto/DexMetadataConfig;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexMetadataConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 290
    new-instance v0, Lcom/android/server/art/proto/DexMetadataConfig;

    invoke-direct {v0}, Lcom/android/server/art/proto/DexMetadataConfig;-><init>()V

    .line 293
    sput-object v0, Lcom/android/server/art/proto/DexMetadataConfig;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexMetadataConfig;

    .line 294
    const-class v1, Lcom/android/server/art/proto/DexMetadataConfig;

    invoke-static {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 19
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lcom/android/server/art/proto/DexMetadataConfig;->enableEmbeddedProfile_:Z

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/art/proto/DexMetadataConfig;
    .registers 1

    .line 299
    sget-object v0, Lcom/android/server/art/proto/DexMetadataConfig;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexMetadataConfig;

    return-object v0
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/android/server/art/proto/DexMetadataConfig;
    .registers 2

    .line 117
    sget-object v0, Lcom/android/server/art/proto/DexMetadataConfig;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexMetadataConfig;

    invoke-static {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/proto/DexMetadataConfig;

    return-object p0
.end method

.method private setEnableEmbeddedProfile(Z)V
    .registers 3

    .line 61
    iget v0, p0, Lcom/android/server/art/proto/DexMetadataConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/art/proto/DexMetadataConfig;->bitField0_:I

    .line 62
    iput-boolean p1, p0, Lcom/android/server/art/proto/DexMetadataConfig;->enableEmbeddedProfile_:Z

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 241
    sget-object p0, Lcom/android/server/art/proto/DexMetadataConfig$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 283
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 277
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 262
    :pswitch_19
    sget-object p0, Lcom/android/server/art/proto/DexMetadataConfig;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 264
    const-class p1, Lcom/android/server/art/proto/DexMetadataConfig;

    monitor-enter p1

    .line 265
    :try_start_20
    sget-object p0, Lcom/android/server/art/proto/DexMetadataConfig;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 267
    new-instance p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/art/proto/DexMetadataConfig;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexMetadataConfig;

    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 270
    sput-object p0, Lcom/android/server/art/proto/DexMetadataConfig;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 272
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

    .line 259
    :pswitch_35
    sget-object p0, Lcom/android/server/art/proto/DexMetadataConfig;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexMetadataConfig;

    return-object p0

    .line 249
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "enableEmbeddedProfile_"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 253
    const-string p1, "\u0001\u0001\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u0000\u0001\u1007\u0000"

    .line 255
    sget-object p2, Lcom/android/server/art/proto/DexMetadataConfig;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexMetadataConfig;

    invoke-static {p2, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 246
    :pswitch_49
    new-instance p0, Lcom/android/server/art/proto/DexMetadataConfig$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/art/proto/DexMetadataConfig$Builder;-><init>(Lcom/android/server/art/proto/DexMetadataConfig-IA;)V

    return-object p0

    .line 243
    :pswitch_4f
    new-instance p0, Lcom/android/server/art/proto/DexMetadataConfig;

    invoke-direct {p0}, Lcom/android/server/art/proto/DexMetadataConfig;-><init>()V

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

.method public getEnableEmbeddedProfile()Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/server/art/proto/DexMetadataConfig;->enableEmbeddedProfile_:Z

    return p0
.end method

.method public hasEnableEmbeddedProfile()Z
    .registers 2

    .line 36
    iget p0, p0, Lcom/android/server/art/proto/DexMetadataConfig;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method
