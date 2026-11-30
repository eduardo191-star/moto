.class public Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;
.super Ljava/lang/Object;
.source "UuidBundleWrapper.java"


# instance fields
.field private mServiceInstanceID:Ljava/util/Optional;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;->mServiceInstanceID:Ljava/util/Optional;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;
    .registers 2

    .line 89
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;->mServiceInstanceID:Ljava/util/Optional;

    invoke-direct {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;-><init>(Ljava/util/Optional;)V

    return-object v0
.end method

.method public setServiceInstanceID(Ljava/util/Optional;)Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;
    .registers 2

    .line 84
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;->mServiceInstanceID:Ljava/util/Optional;

    return-object p0
.end method
