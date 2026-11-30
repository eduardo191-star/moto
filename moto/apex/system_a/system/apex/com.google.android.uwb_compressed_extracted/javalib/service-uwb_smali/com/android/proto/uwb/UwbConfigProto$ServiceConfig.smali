.class public final Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;
.super Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;
.source "UwbConfigProto.java"

# interfaces
.implements Lcom/android/x/uwb/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final ADF_STATUS_FIELD_NUMBER:I = 0x5

.field private static final DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

.field public static final PACKAGE_NAME_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Lcom/android/x/uwb/com/google/protobuf/Parser; = null

.field public static final SECURE_BLOB_FIELD_NUMBER:I = 0x8

.field public static final SERVICE_ADF_OID_FIELD_NUMBER:I = 0x7

.field public static final SERVICE_APPLET_ID_FIELD_NUMBER:I = 0x6

.field public static final SERVICE_ID_FIELD_NUMBER:I = 0x4

.field public static final SERVICE_INSTANCE_ID_FIELD_NUMBER:I = 0x1

.field public static final UID_FIELD_NUMBER:I = 0x2


# instance fields
.field private adfStatus_:I

.field private bitField0_:I

.field private memoizedIsInitialized:B

.field private packageName_:Ljava/lang/String;

.field private secureBlob_:Lcom/android/x/uwb/com/google/protobuf/ByteString;

.field private serviceAdfOid_:Lcom/android/x/uwb/com/google/protobuf/ByteString;

.field private serviceAppletId_:I

.field private serviceId_:I

.field private serviceInstanceId_:Ljava/lang/String;

.field private uid_:I


# direct methods
.method static bridge synthetic -$$Nest$msetAdfStatus(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->setAdfStatus(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetPackageName(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->setPackageName(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSecureBlob(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;Lcom/android/x/uwb/com/google/protobuf/ByteString;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->setSecureBlob(Lcom/android/x/uwb/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetServiceAdfOid(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;Lcom/android/x/uwb/com/google/protobuf/ByteString;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->setServiceAdfOid(Lcom/android/x/uwb/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetServiceAppletId(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->setServiceAppletId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetServiceId(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->setServiceId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetServiceInstanceId(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->setServiceInstanceId(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUid(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->setUid(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 943
    new-instance v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-direct {v0}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;-><init>()V

    .line 946
    sput-object v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    .line 947
    const-class v1, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-static {v1, v0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 126
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;-><init>()V

    const/4 v0, 0x2

    .line 878
    iput-byte v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->memoizedIsInitialized:B

    .line 127
    const-string v0, ""

    iput-object v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->serviceInstanceId_:Ljava/lang/String;

    .line 128
    iput-object v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->packageName_:Ljava/lang/String;

    .line 129
    sget-object v0, Lcom/android/x/uwb/com/google/protobuf/ByteString;->EMPTY:Lcom/android/x/uwb/com/google/protobuf/ByteString;

    iput-object v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->serviceAdfOid_:Lcom/android/x/uwb/com/google/protobuf/ByteString;

    .line 130
    iput-object v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->secureBlob_:Lcom/android/x/uwb/com/google/protobuf/ByteString;

    return-void
.end method

.method public static newBuilder()Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;
    .registers 1

    .line 526
    sget-object v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;

    return-object v0
.end method

.method private setAdfStatus(I)V
    .registers 3

    .line 334
    iget v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x10

    iput v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    .line 335
    iput p1, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->adfStatus_:I

    return-void
.end method

.method private setPackageName(Ljava/lang/String;)V
    .registers 3

    .line 256
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 257
    iget v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    .line 258
    iput-object p1, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->packageName_:Ljava/lang/String;

    return-void
.end method

.method private setSecureBlob(Lcom/android/x/uwb/com/google/protobuf/ByteString;)V
    .registers 3

    .line 437
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 438
    iget v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    .line 439
    iput-object p1, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->secureBlob_:Lcom/android/x/uwb/com/google/protobuf/ByteString;

    return-void
.end method

.method private setServiceAdfOid(Lcom/android/x/uwb/com/google/protobuf/ByteString;)V
    .registers 3

    .line 402
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 403
    iget v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x40

    iput v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    .line 404
    iput-object p1, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->serviceAdfOid_:Lcom/android/x/uwb/com/google/protobuf/ByteString;

    return-void
.end method

.method private setServiceAppletId(I)V
    .registers 3

    .line 368
    iget v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    .line 369
    iput p1, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->serviceAppletId_:I

    return-void
.end method

.method private setServiceId(I)V
    .registers 3

    .line 300
    iget v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    .line 301
    iput p1, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->serviceId_:I

    return-void
.end method

.method private setServiceInstanceId(Ljava/lang/String;)V
    .registers 3

    .line 167
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 168
    iget v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    .line 169
    iput-object p1, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->serviceInstanceId_:Ljava/lang/String;

    return-void
.end method

.method private setUid(I)V
    .registers 3

    .line 211
    iget v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->bitField0_:I

    .line 212
    iput p1, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->uid_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    .line 884
    sget-object p3, Lcom/android/proto/uwb/UwbConfigProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, p3, p1

    const/4 p3, 0x0

    packed-switch p1, :pswitch_data_68

    .line 936
    throw p3

    :pswitch_d
    if-nez p2, :cond_11

    const/4 p1, 0x0

    goto :goto_12

    :cond_11
    const/4 p1, 0x1

    :goto_12
    int-to-byte p1, p1

    .line 931
    iput-byte p1, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->memoizedIsInitialized:B

    return-object p3

    .line 928
    :pswitch_16
    iget-byte p0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->memoizedIsInitialized:B

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 913
    :pswitch_1d
    sget-object p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->PARSER:Lcom/android/x/uwb/com/google/protobuf/Parser;

    if-nez p0, :cond_39

    .line 915
    const-class p1, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    monitor-enter p1

    .line 916
    :try_start_24
    sget-object p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->PARSER:Lcom/android/x/uwb/com/google/protobuf/Parser;

    if-nez p0, :cond_35

    .line 918
    new-instance p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-direct {p0, p2}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;)V

    .line 921
    sput-object p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->PARSER:Lcom/android/x/uwb/com/google/protobuf/Parser;

    goto :goto_35

    :catchall_32
    move-exception v0

    move-object p0, v0

    goto :goto_37

    .line 923
    :cond_35
    :goto_35
    monitor-exit p1

    return-object p0

    :goto_37
    monitor-exit p1
    :try_end_38
    .catchall {:try_start_24 .. :try_end_38} :catchall_32

    throw p0

    :cond_39
    return-object p0

    .line 910
    :pswitch_3a
    sget-object p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    return-object p0

    .line 892
    :pswitch_3d
    const-string v0, "bitField0_"

    const-string v1, "serviceInstanceId_"

    const-string v2, "uid_"

    const-string v3, "packageName_"

    const-string v4, "serviceId_"

    const-string v5, "adfStatus_"

    const-string v6, "serviceAppletId_"

    const-string v7, "serviceAdfOid_"

    const-string v8, "secureBlob_"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/Object;

    move-result-object p0

    .line 903
    const-string p1, "\u0001\u0008\u0000\u0001\u0001\u0008\u0008\u0000\u0000\u0005\u0001\u1508\u0000\u0002\u1504\u0001\u0003\u1508\u0002\u0004\u1504\u0003\u0005\u1504\u0004\u0006\u1004\u0005\u0007\u100a\u0006\u0008\u100a\u0007"

    .line 907
    sget-object p2, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-static {p2, p1, p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/x/uwb/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 889
    :pswitch_5c
    new-instance p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;

    invoke-direct {p0, p3}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;-><init>(Lcom/android/proto/uwb/UwbConfigProto-IA;)V

    return-object p0

    .line 886
    :pswitch_62
    new-instance p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-direct {p0}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;-><init>()V

    return-object p0

    :pswitch_data_68
    .packed-switch 0x1
        :pswitch_62
        :pswitch_5c
        :pswitch_3d
        :pswitch_3a
        :pswitch_1d
        :pswitch_16
        :pswitch_d
    .end packed-switch
.end method

.method public getAdfStatus()I
    .registers 1

    .line 327
    iget p0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->adfStatus_:I

    return p0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 1

    .line 238
    iget-object p0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->packageName_:Ljava/lang/String;

    return-object p0
.end method

.method public getSecureBlob()Lcom/android/x/uwb/com/google/protobuf/ByteString;
    .registers 1

    .line 430
    iget-object p0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->secureBlob_:Lcom/android/x/uwb/com/google/protobuf/ByteString;

    return-object p0
.end method

.method public getServiceAdfOid()Lcom/android/x/uwb/com/google/protobuf/ByteString;
    .registers 1

    .line 395
    iget-object p0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->serviceAdfOid_:Lcom/android/x/uwb/com/google/protobuf/ByteString;

    return-object p0
.end method

.method public getServiceAppletId()I
    .registers 1

    .line 361
    iget p0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->serviceAppletId_:I

    return p0
.end method

.method public getServiceId()I
    .registers 1

    .line 293
    iget p0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->serviceId_:I

    return p0
.end method

.method public getServiceInstanceId()Ljava/lang/String;
    .registers 1

    .line 149
    iget-object p0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->serviceInstanceId_:Ljava/lang/String;

    return-object p0
.end method

.method public getUid()I
    .registers 1

    .line 204
    iget p0, p0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->uid_:I

    return p0
.end method
