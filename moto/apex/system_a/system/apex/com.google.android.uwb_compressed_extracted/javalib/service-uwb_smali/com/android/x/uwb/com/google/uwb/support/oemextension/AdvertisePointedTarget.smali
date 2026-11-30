.class public Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget;
.super Ljava/lang/Object;
.source "AdvertisePointedTarget.java"


# instance fields
.field private final mAdvertisePointingResult:Z

.field private final mMacAddress:Landroid/uwb/UwbAddress;


# direct methods
.method public constructor <init>(Landroid/uwb/UwbAddress;Z)V
    .registers 3

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget;->mMacAddress:Landroid/uwb/UwbAddress;

    .line 48
    iput-boolean p2, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget;->mAdvertisePointingResult:Z

    return-void
.end method

.method private static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 68
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 70
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method

.method public static getBundleVersion()I
    .registers 1

    .line 0
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public toBundle()Landroid/os/PersistableBundle;
    .registers 4

    .line 88
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 89
    const-string v1, "bundle_version"

    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget;->getBundleVersion()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 90
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget;->mMacAddress:Landroid/uwb/UwbAddress;

    invoke-virtual {v1}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "mac_address"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 91
    const-string v1, "advertise_pointing_result"

    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget;->mAdvertisePointingResult:Z

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    return-object v0
.end method
