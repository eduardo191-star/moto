.class public Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;
.super Ljava/lang/Object;
.source "AdvertisePointedTarget.java"


# instance fields
.field private final mAdvertisePointingResult:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private final mMacAddress:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;->mMacAddress:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 116
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;->mAdvertisePointingResult:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget;
    .registers 3

    .line 130
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget;

    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;->mMacAddress:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 131
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/uwb/UwbAddress;

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;->mAdvertisePointingResult:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 132
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-direct {v0, v1, p0}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget;-><init>(Landroid/uwb/UwbAddress;Z)V

    return-object v0
.end method

.method public setAdvertisePointingResult(Z)Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;
    .registers 3

    .line 125
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;->mAdvertisePointingResult:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setMacAddress([B)Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;
    .registers 3

    .line 119
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;->mMacAddress:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
