.class public abstract Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil;
.super Ljava/lang/Object;
.source "KeepaliveResourceUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil$KeepaliveDeviceConfigurationException;
    }
.end annotation


# direct methods
.method public static getSupportedKeepalives(Landroid/content/Context;)[I
    .registers 8

    .line 43
    :try_start_0
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    .line 44
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f030003

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0
    :try_end_10
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_10} :catch_11

    goto :goto_12

    :catch_11
    const/4 p0, 0x0

    :goto_12
    if-eqz p0, :cond_96

    const/16 v0, 0xb

    .line 49
    new-array v0, v0, [I

    .line 50
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_1b
    if-ge v3, v1, :cond_95

    aget-object v4, p0, v3

    .line 51
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_8d

    .line 54
    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 55
    array-length v5, v4

    const/4 v6, 0x2

    if-ne v5, v6, :cond_85

    .line 62
    :try_start_2f
    aget-object v5, v4, v2

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x1

    .line 63
    aget-object v4, v4, v6

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_3c
    .catch Ljava/lang/NumberFormatException; {:try_start_2f .. :try_end_3c} :catch_7d

    .line 68
    invoke-static {v5}, Landroid/net/NetworkCapabilities;->isValidTransport(I)Z

    move-result v6

    if-eqz v6, :cond_69

    if-ltz v4, :cond_49

    .line 77
    aput v4, v0, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 73
    :cond_49
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil$KeepaliveDeviceConfigurationException;

    .line 75
    invoke-static {v5}, Landroid/net/NetworkCapabilities;->transportNameOf(I)Ljava/lang/String;

    move-result-object v0

    .line 73
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid supported count "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil$KeepaliveDeviceConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 69
    :cond_69
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil$KeepaliveDeviceConfigurationException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid transport "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil$KeepaliveDeviceConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 65
    :catch_7d
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil$KeepaliveDeviceConfigurationException;

    const-string v0, "Invalid number format"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil$KeepaliveDeviceConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 56
    :cond_85
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil$KeepaliveDeviceConfigurationException;

    const-string v0, "Invalid parameter length"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil$KeepaliveDeviceConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 52
    :cond_8d
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil$KeepaliveDeviceConfigurationException;

    const-string v0, "Empty string"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil$KeepaliveDeviceConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_95
    return-object v0

    .line 47
    :cond_96
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil$KeepaliveDeviceConfigurationException;

    const-string v0, "invalid resource"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil$KeepaliveDeviceConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
