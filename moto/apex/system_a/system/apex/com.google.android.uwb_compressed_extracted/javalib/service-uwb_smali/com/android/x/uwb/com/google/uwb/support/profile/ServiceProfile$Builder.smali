.class public Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile$Builder;
.super Ljava/lang/Object;
.source "ServiceProfile.java"


# instance fields
.field private final mServiceID:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile$Builder;->mServiceID:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;
    .registers 2

    .line 80
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile$Builder;->mServiceID:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 81
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-direct {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;-><init>(I)V

    return-object v0
.end method

.method public setServiceID(I)Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile$Builder;
    .registers 3

    .line 75
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile$Builder;->mServiceID:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
