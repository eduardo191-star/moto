.class public final Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final DISPLAY_NAME_MAX_LENGTH:I = 0x80


# direct methods
.method public static isValidDisplayName(Ljava/lang/String;)Z
    .registers 1

    .line 1
    if-eqz p0, :cond_e

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    if-nez p0, :cond_e

    .line 12
    .line 13
    const/4 p0, 0x1

    .line 14
    return p0

    .line 15
    :cond_e
    const/4 p0, 0x0

    .line 16
    return p0
.end method

.method public static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/16 v1, 0x80

    .line 6
    .line 7
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0
.end method


# virtual methods
.method public final getCurrentDevice(Landroid/content/Context;)Lcom/android/server/healthconnect/device/DeviceDataSource;
    .registers 4

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/device/DeviceDataSource;

    .line 2
    .line 3
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 4
    .line 5
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;->getSerial()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    const-string p0, "DeviceDataSourceHelper"

    .line 11
    .line 12
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    :try_start_f
    const-string v1, "device_name"

    .line 17
    .line 18
    invoke-static {p1, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-static {p1}, Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;->isValidDisplayName(Ljava/lang/String;)Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-eqz v1, :cond_26

    .line 27
    .line 28
    invoke-static {p1}, Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_1f} :catch_20

    .line 32
    goto :goto_3a

    .line 33
    :catch_20
    move-exception p1

    .line 34
    const-string v1, "Failed to read Settings.Global.DEVICE_NAME"

    .line 35
    .line 36
    invoke-static {p0, v1, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 37
    .line 38
    .line 39
    :cond_26
    sget-object p1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 40
    .line 41
    invoke-static {p1}, Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;->isValidDisplayName(Ljava/lang/String;)Z

    .line 42
    .line 43
    .line 44
    move-result v1

    .line 45
    if-eqz v1, :cond_33

    .line 46
    .line 47
    invoke-static {p1}, Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    goto :goto_3a

    .line 52
    :cond_33
    const-string p1, "Could not determine a valid device name."

    .line 53
    .line 54
    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    .line 56
    .line 57
    const-string p0, "Unknown Device"

    .line 58
    .line 59
    :goto_3a
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 60
    .line 61
    .line 62
    iput-object p0, v0, Lcom/android/server/healthconnect/device/DeviceDataSource;->mDisplayName:Ljava/lang/String;

    .line 63
    .line 64
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 65
    .line 66
    .line 67
    return-object v0
.end method

.method public getSerial()Ljava/lang/String;
    .registers 1

    .line 1
    invoke-static {}, Landroid/os/Build;->getSerial()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
