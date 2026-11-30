.class public Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;
.super Ljava/lang/Object;
.source "UuidBundleWrapper.java"


# instance fields
.field private final mServiceInstanceID:Ljava/util/Optional;


# direct methods
.method public constructor <init>(Ljava/util/Optional;)V
    .registers 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;->mServiceInstanceID:Ljava/util/Optional;

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;
    .registers 3

    .line 61
    const-string v0, "bundle_version"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    .line 63
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;

    move-result-object p0

    return-object p0

    .line 66
    :cond_e
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getBundleVersion()I
    .registers 1

    .line 0
    const/4 v0, 0x1

    return v0
.end method

.method public static isUuidBundle(Landroid/os/PersistableBundle;)Z
    .registers 2

    .line 57
    const-string v0, "service_instance_id"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;
    .registers 4

    .line 71
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;-><init>()V

    .line 72
    const-string v1, "service_instance_id"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 74
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 73
    invoke-static {p0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;->setServiceInstanceID(Ljava/util/Optional;)Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;

    .line 76
    :cond_1c
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getServiceInstanceID()Ljava/util/Optional;
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;->mServiceInstanceID:Ljava/util/Optional;

    return-object p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 4

    .line 48
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 49
    const-string v1, "bundle_version"

    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;->getBundleVersion()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 50
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;->mServiceInstanceID:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 51
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;->mServiceInstanceID:Ljava/util/Optional;

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/UUID;

    invoke-virtual {p0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "service_instance_id"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_27
    return-object v0
.end method
