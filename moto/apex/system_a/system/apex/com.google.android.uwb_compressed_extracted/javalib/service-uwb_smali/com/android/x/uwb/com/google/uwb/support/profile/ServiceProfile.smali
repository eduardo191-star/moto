.class public Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;
.super Ljava/lang/Object;
.source "ServiceProfile.java"


# instance fields
.field private final mServiceID:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;->mServiceID:I

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;
    .registers 3

    .line 55
    const-string v0, "bundle_version"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    .line 57
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;

    move-result-object p0

    return-object p0

    .line 60
    :cond_e
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;
    .registers 3

    .line 65
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile$Builder;-><init>()V

    const-string v1, "service_id"

    .line 66
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile$Builder;->setServiceID(I)Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile$Builder;

    move-result-object p0

    .line 67
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getServiceID()I
    .registers 1

    .line 40
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;->mServiceID:I

    return p0
.end method
