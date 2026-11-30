.class public abstract Landroid/net/connectivity/com/android/net/module/util/NetworkMonitorUtils;
.super Ljava/lang/Object;
.source "NetworkMonitorUtils.java"


# static fields
.field private static final TRANSPORT_TEST:I = 0x7


# direct methods
.method public static isPrivateDnsValidationRequired(Landroid/net/NetworkCapabilities;)Z
    .registers 8

    .line 72
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lt v0, v1, :cond_12

    const/16 v0, 0x1c

    .line 73
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-nez v0, :cond_12

    move v0, v3

    goto :goto_13

    :cond_12
    move v0, v2

    :goto_13
    const/16 v1, 0x16

    .line 74
    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    const/16 v4, 0xe

    if-eqz v1, :cond_25

    .line 75
    invoke-virtual {p0, v4}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-eqz v1, :cond_25

    move v1, v3

    goto :goto_26

    :cond_25
    move v1, v2

    :goto_26
    const/16 v5, 0xd

    .line 76
    invoke-virtual {p0, v5}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v6

    if-eqz v6, :cond_36

    .line 77
    invoke-virtual {p0, v4}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v4

    if-eqz v4, :cond_36

    move v4, v3

    goto :goto_37

    :cond_36
    move v4, v2

    :goto_37
    const/16 v6, 0xc

    .line 80
    invoke-virtual {p0, v6}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v6

    if-eqz v6, :cond_46

    if-nez v0, :cond_45

    if-nez v1, :cond_45

    if-eqz v4, :cond_46

    :cond_45
    return v3

    :cond_46
    const/4 v0, 0x7

    .line 89
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_6e

    invoke-virtual {p0, v5}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_6e

    .line 90
    invoke-virtual {p0, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-nez v0, :cond_6d

    .line 91
    invoke-virtual {p0, v2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-nez v0, :cond_6d

    const/4 v0, 0x2

    .line 92
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-nez v0, :cond_6d

    const/4 v0, 0x3

    .line 93
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    if-eqz p0, :cond_6e

    :cond_6d
    return v3

    :cond_6e
    return v2
.end method
