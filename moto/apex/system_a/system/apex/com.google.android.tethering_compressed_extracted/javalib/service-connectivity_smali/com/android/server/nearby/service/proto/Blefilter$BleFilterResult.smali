.class public final Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;,
        Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$Builder;
    }
.end annotation


# static fields
.field public static final BLE_SERVICE_DATA_FIELD_NUMBER:I = 0x8

.field public static final BLUETOOTH_ADDRESS_FIELD_NUMBER:I = 0x5

.field public static final DATA_ELEMENT_FIELD_NUMBER:I = 0x7

.field private static final DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;

.field public static final ID_FIELD_NUMBER:I = 0x1

.field public static final INTENT_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PUBLIC_CREDENTIAL_FIELD_NUMBER:I = 0x6

.field public static final RESULT_TYPE_FIELD_NUMBER:I = 0x9

.field public static final RSSI_FIELD_NUMBER:I = 0x3

.field public static final TIMESTAMP_NS_FIELD_NUMBER:I = 0xa

.field public static final TX_POWER_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private bleServiceData_:Landroid/net/connectivity/com/google/protobuf/ByteString;

.field private bluetoothAddress_:Landroid/net/connectivity/com/google/protobuf/ByteString;

.field private dataElement_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private id_:I

.field private intent_:I

.field private publicCredential_:Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

.field private resultType_:I

.field private rssi_:I

.field private timestampNs_:J

.field private txPower_:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 4964
    new-instance v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;

    invoke-direct {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;-><init>()V

    .line 4967
    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;

    .line 4968
    const-class v1, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 3765
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 3766
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/ByteString;->EMPTY:Landroid/net/connectivity/com/google/protobuf/ByteString;

    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->bluetoothAddress_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    .line 3767
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->dataElement_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    .line 3768
    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->bleServiceData_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 17

    .line 4902
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_68

    .line 4957
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 4950
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 4935
    :pswitch_13
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 4937
    const-class p1, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;

    monitor-enter p1

    .line 4938
    :try_start_1a
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 4940
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 4943
    sput-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 4945
    :cond_2b
    :goto_2b
    monitor-exit p1

    return-object p0

    :goto_2d
    monitor-exit p1
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_28

    throw p0

    :cond_2f
    return-object p0

    .line 4932
    :pswitch_30
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;

    return-object p0

    .line 4910
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "id_"

    const-string v2, "txPower_"

    const-string v3, "rssi_"

    const-string v4, "intent_"

    const-string v5, "bluetoothAddress_"

    const-string v6, "publicCredential_"

    const-string v7, "dataElement_"

    const-class v8, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    const-string v9, "bleServiceData_"

    const-string v10, "resultType_"

    .line 4922
    invoke-static {}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->internalGetVerifier()Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v11

    const-string v12, "timestampNs_"

    filled-new-array/range {v0 .. v12}, [Ljava/lang/Object;

    move-result-object p0

    .line 4925
    const-string p1, "\u0001\n\u0000\u0001\u0001\n\n\u0000\u0001\u0000\u0001\u100b\u0000\u0002\u1004\u0001\u0003\u1004\u0002\u0004\u100b\u0003\u0005\u100a\u0004\u0006\u1009\u0005\u0007\u001b\u0008\u100a\u0006\t\u180c\u0007\n\u1003\u0008"

    .line 4929
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;

    invoke-static {v0, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 4907
    :pswitch_5c
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$Builder;-><init>(Lcom/android/server/nearby/service/proto/Blefilter-IA;)V

    return-object p0

    .line 4904
    :pswitch_62
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;

    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;-><init>()V

    return-object p0

    :pswitch_data_68
    .packed-switch 0x1
        :pswitch_62
        :pswitch_5c
        :pswitch_33
        :pswitch_30
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getBleServiceData()Landroid/net/connectivity/com/google/protobuf/ByteString;
    .registers 1

    .line 4213
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->bleServiceData_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-object p0
.end method

.method public getBluetoothAddress()Landroid/net/connectivity/com/google/protobuf/ByteString;
    .registers 1

    .line 4033
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->bluetoothAddress_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-object p0
.end method

.method public getDataElementList()Ljava/util/List;
    .registers 1

    .line 4107
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->dataElement_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getIntent()I
    .registers 1

    .line 3999
    iget p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->intent_:I

    return p0
.end method

.method public getPublicCredential()Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;
    .registers 1

    .line 4066
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->publicCredential_:Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->getDefaultInstance()Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getRssi()I
    .registers 1

    .line 3965
    iget p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->rssi_:I

    return p0
.end method

.method public getTimestampNs()J
    .registers 3

    .line 4293
    iget-wide v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->timestampNs_:J

    return-wide v0
.end method

.method public getTxPower()I
    .registers 1

    .line 3931
    iget p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->txPower_:I

    return p0
.end method

.method public hasBleServiceData()Z
    .registers 1

    .line 4205
    iget p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->bitField0_:I

    and-int/lit8 p0, p0, 0x40

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasBluetoothAddress()Z
    .registers 1

    .line 4025
    iget p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->bitField0_:I

    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasIntent()Z
    .registers 1

    .line 3991
    iget p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->bitField0_:I

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasPublicCredential()Z
    .registers 1

    .line 4059
    iget p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->bitField0_:I

    and-int/lit8 p0, p0, 0x20

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasTimestampNs()Z
    .registers 1

    .line 4280
    iget p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->bitField0_:I

    and-int/lit16 p0, p0, 0x100

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasTxPower()Z
    .registers 1

    .line 3923
    iget p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->bitField0_:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
