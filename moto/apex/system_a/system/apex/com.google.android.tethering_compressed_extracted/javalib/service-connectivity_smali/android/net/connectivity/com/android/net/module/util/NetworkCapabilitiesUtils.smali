.class public abstract Landroid/net/connectivity/com/android/net/module/util/NetworkCapabilitiesUtils;
.super Ljava/lang/Object;
.source "NetworkCapabilitiesUtils.java"


# static fields
.field private static final DISPLAY_TRANSPORT_PRIORITIES:[I

.field public static final RESTRICTED_CAPABILITIES:J = 0x2e88007bcL

.field public static final UNRESTRICTED_CAPABILITIES:J = 0x1043L


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x8

    .line 75
    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkCapabilitiesUtils;->DISPLAY_TRANSPORT_PRIORITIES:[I

    return-void

    :array_a
    .array-data 4
        0x4
        0x0
        0x5
        0x2
        0x1
        0x3
        0x8
        0xa
    .end array-data
.end method

.method public static getDisplayTransport([I)I
    .registers 7

    .line 148
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkCapabilitiesUtils;->DISPLAY_TRANSPORT_PRIORITIES:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_13

    aget v4, v0, v3

    .line 149
    invoke-static {p0, v4}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains([II)Z

    move-result v5

    if-eqz v5, :cond_10

    return v4

    :cond_10
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 154
    :cond_13
    array-length v0, p0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_1a

    .line 160
    aget p0, p0, v2

    return p0

    .line 158
    :cond_1a
    const-string p0, "No transport in the provided array"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method
