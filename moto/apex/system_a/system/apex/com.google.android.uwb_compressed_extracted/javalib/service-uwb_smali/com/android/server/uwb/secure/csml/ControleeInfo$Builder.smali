.class public Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;
.super Ljava/lang/Object;
.source "ControleeInfo.java"


# instance fields
.field private mUwbCapability:Ljava/util/Optional;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;->mUwbCapability:Ljava/util/Optional;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/uwb/secure/csml/ControleeInfo;
    .registers 2

    .line 128
    new-instance v0, Lcom/android/server/uwb/secure/csml/ControleeInfo;

    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;->mUwbCapability:Ljava/util/Optional;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/csml/ControleeInfo;-><init>(Ljava/util/Optional;)V

    return-object v0
.end method

.method public setUwbCapability(Lcom/android/server/uwb/secure/csml/UwbCapability;)Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;
    .registers 2

    .line 122
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;->mUwbCapability:Ljava/util/Optional;

    return-object p0
.end method
