.class abstract synthetic Lcom/android/server/uwb/discovery/DiscoveryProviderFactory$1;
.super Ljava/lang/Object;
.source "DiscoveryProviderFactory.java"


# static fields
.field static final synthetic $SwitchMap$com$android$server$uwb$discovery$info$DiscoveryInfo$TransportType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 53
    invoke-static {}, Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;->values()[Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/android/server/uwb/discovery/DiscoveryProviderFactory$1;->$SwitchMap$com$android$server$uwb$discovery$info$DiscoveryInfo$TransportType:[I

    :try_start_9
    sget-object v1, Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;->BLE:Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    return-void
.end method
