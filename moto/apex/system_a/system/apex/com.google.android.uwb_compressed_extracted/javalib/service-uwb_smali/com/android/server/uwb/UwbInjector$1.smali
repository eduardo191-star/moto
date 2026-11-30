.class abstract synthetic Lcom/android/server/uwb/UwbInjector$1;
.super Ljava/lang/Object;
.source "UwbInjector.java"


# static fields
.field static final synthetic $SwitchMap$com$android$server$uwb$DeviceConfigFacade$PoseSourceType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 563
    invoke-static {}, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->values()[Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/android/server/uwb/UwbInjector$1;->$SwitchMap$com$android$server$uwb$DeviceConfigFacade$PoseSourceType:[I

    :try_start_9
    sget-object v1, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->NONE:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/android/server/uwb/UwbInjector$1;->$SwitchMap$com$android$server$uwb$DeviceConfigFacade$PoseSourceType:[I

    sget-object v1, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->ROTATION_VECTOR:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/android/server/uwb/UwbInjector$1;->$SwitchMap$com$android$server$uwb$DeviceConfigFacade$PoseSourceType:[I

    sget-object v1, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->GYRO:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/android/server/uwb/UwbInjector$1;->$SwitchMap$com$android$server$uwb$DeviceConfigFacade$PoseSourceType:[I

    sget-object v1, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->SIXDOF:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/android/server/uwb/UwbInjector$1;->$SwitchMap$com$android$server$uwb$DeviceConfigFacade$PoseSourceType:[I

    sget-object v1, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->DOUBLE_INTEGRATE:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    return-void
.end method
