.class public abstract Lcom/android/x/ranging/com/google/uwb/support/base/Params;
.super Ljava/lang/Object;
.source "Params.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBundleVersion(Landroid/os/PersistableBundle;)I
    .registers 3

    .line 57
    const-string v0, "bundle_version"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static isProtocol(Landroid/os/PersistableBundle;Ljava/lang/String;)Z
    .registers 4

    .line 61
    const-string v0, "protocol_name"

    const-string v1, "unknown"

    invoke-virtual {p0, v0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private toBytes()[B
    .registers 3

    .line 45
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 46
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/os/PersistableBundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 47
    invoke-virtual {v0}, Landroid/os/Parcel;->marshall()[B

    move-result-object p0

    .line 48
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 71
    instance-of v0, p1, Lcom/android/x/ranging/com/google/uwb/support/base/Params;

    if-eqz v0, :cond_16

    invoke-direct {p0}, Lcom/android/x/ranging/com/google/uwb/support/base/Params;->toBytes()[B

    move-result-object p0

    check-cast p1, Lcom/android/x/ranging/com/google/uwb/support/base/Params;

    invoke-direct {p1}, Lcom/android/x/ranging/com/google/uwb/support/base/Params;->toBytes()[B

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method protected abstract getBundleVersion()I
.end method

.method public abstract getProtocolName()Ljava/lang/String;
.end method

.method public hashCode()I
    .registers 1

    .line 66
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/uwb/support/base/Params;->toBytes()[B

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 4

    .line 38
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 39
    const-string v1, "bundle_version"

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/uwb/support/base/Params;->getBundleVersion()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 40
    const-string v1, "protocol_name"

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/uwb/support/base/Params;->getProtocolName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
