.class abstract synthetic Lcom/android/server/uwb/discovery/TransportProvider$1;
.super Ljava/lang/Object;
.source "TransportProvider.java"


# static fields
.field static final synthetic $SwitchMap$com$android$server$uwb$discovery$info$AdminErrorMessage$ErrorType:[I

.field static final synthetic $SwitchMap$com$android$server$uwb$discovery$info$AdminEventMessage$EventType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 269
    invoke-static {}, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->values()[Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/android/server/uwb/discovery/TransportProvider$1;->$SwitchMap$com$android$server$uwb$discovery$info$AdminEventMessage$EventType:[I

    const/4 v1, 0x1

    :try_start_a
    sget-object v2, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->CAPABILITIES_CHANGED:Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_12} :catch_12

    .line 252
    :catch_12
    invoke-static {}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->values()[Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/android/server/uwb/discovery/TransportProvider$1;->$SwitchMap$com$android$server$uwb$discovery$info$AdminErrorMessage$ErrorType:[I

    :try_start_1b
    sget-object v2, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->DATA_PACKET_LENGTH_OVERFLOW:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_23
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1b .. :try_end_23} :catch_23

    :catch_23
    :try_start_23
    sget-object v0, Lcom/android/server/uwb/discovery/TransportProvider$1;->$SwitchMap$com$android$server$uwb$discovery$info$AdminErrorMessage$ErrorType:[I

    sget-object v1, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->MESSAGE_LENGTH_OVERFLOW:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_2e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_23 .. :try_end_2e} :catch_2e

    :catch_2e
    :try_start_2e
    sget-object v0, Lcom/android/server/uwb/discovery/TransportProvider$1;->$SwitchMap$com$android$server$uwb$discovery$info$AdminErrorMessage$ErrorType:[I

    sget-object v1, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->TOO_MANY_CONCURRENT_FRAGMENTED_MESSAGE_SESSIONS:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2e .. :try_end_39} :catch_39

    :catch_39
    :try_start_39
    sget-object v0, Lcom/android/server/uwb/discovery/TransportProvider$1;->$SwitchMap$com$android$server$uwb$discovery$info$AdminErrorMessage$ErrorType:[I

    sget-object v1, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_INVALID:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_44
    .catch Ljava/lang/NoSuchFieldError; {:try_start_39 .. :try_end_44} :catch_44

    :catch_44
    :try_start_44
    sget-object v0, Lcom/android/server/uwb/discovery/TransportProvider$1;->$SwitchMap$com$android$server$uwb$discovery$info$AdminErrorMessage$ErrorType:[I

    sget-object v1, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_INVALID_FOR_RESPONSE:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_44 .. :try_end_4f} :catch_4f

    :catch_4f
    :try_start_4f
    sget-object v0, Lcom/android/server/uwb/discovery/TransportProvider$1;->$SwitchMap$com$android$server$uwb$discovery$info$AdminErrorMessage$ErrorType:[I

    sget-object v1, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_BUSY:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4f .. :try_end_5a} :catch_5a

    :catch_5a
    :try_start_5a
    sget-object v0, Lcom/android/server/uwb/discovery/TransportProvider$1;->$SwitchMap$com$android$server$uwb$discovery$info$AdminErrorMessage$ErrorType:[I

    sget-object v1, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_PROTOCOL_ERROR:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_65
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5a .. :try_end_65} :catch_65

    :catch_65
    :try_start_65
    sget-object v0, Lcom/android/server/uwb/discovery/TransportProvider$1;->$SwitchMap$com$android$server$uwb$discovery$info$AdminErrorMessage$ErrorType:[I

    sget-object v1, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_INTERNAL_ERROR:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_71
    .catch Ljava/lang/NoSuchFieldError; {:try_start_65 .. :try_end_71} :catch_71

    :catch_71
    return-void
.end method
