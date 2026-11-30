.class public Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;
.super Ljava/lang/Object;
.source "RunningProfileSessionInfo.java"


# instance fields
.field private mControleeInfo:Ljava/util/Optional;

.field private mOidOfProvisionedAdf:Lcom/android/server/uwb/util/ObjectIdentifier;

.field private mSecureBlob:Ljava/util/Optional;

.field private mSelectableOidsOfResponder:Ljava/util/Optional;

.field private mSharedPrimarySessionId:Ljava/util/Optional;

.field private mSharedPrimarySessionKeyInfo:Ljava/util/Optional;

.field private mUwbCapability:Lcom/android/server/uwb/secure/csml/UwbCapability;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/secure/csml/UwbCapability;Lcom/android/server/uwb/util/ObjectIdentifier;)V
    .registers 4

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mSelectableOidsOfResponder:Ljava/util/Optional;

    .line 80
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mSharedPrimarySessionId:Ljava/util/Optional;

    .line 81
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mSecureBlob:Ljava/util/Optional;

    .line 82
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mSharedPrimarySessionKeyInfo:Ljava/util/Optional;

    .line 87
    iput-object p1, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mUwbCapability:Lcom/android/server/uwb/secure/csml/UwbCapability;

    .line 88
    iput-object p2, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mOidOfProvisionedAdf:Lcom/android/server/uwb/util/ObjectIdentifier;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/uwb/pm/RunningProfileSessionInfo;
    .registers 10

    .line 126
    new-instance v0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;

    iget-object v1, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mControleeInfo:Ljava/util/Optional;

    iget-object v2, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mUwbCapability:Lcom/android/server/uwb/secure/csml/UwbCapability;

    iget-object v3, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mOidOfProvisionedAdf:Lcom/android/server/uwb/util/ObjectIdentifier;

    iget-object v4, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mSelectableOidsOfResponder:Ljava/util/Optional;

    iget-object v5, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mSharedPrimarySessionId:Ljava/util/Optional;

    iget-object v6, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mSharedPrimarySessionKeyInfo:Ljava/util/Optional;

    iget-object v7, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mSecureBlob:Ljava/util/Optional;

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v8}, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;-><init>(Ljava/util/Optional;Lcom/android/server/uwb/secure/csml/UwbCapability;Lcom/android/server/uwb/util/ObjectIdentifier;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Lcom/android/server/uwb/pm/RunningProfileSessionInfo-IA;)V

    return-object v0
.end method

.method public setControleeInfo(Lcom/android/server/uwb/secure/csml/ControleeInfo;)Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;
    .registers 2

    .line 94
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->mControleeInfo:Ljava/util/Optional;

    return-object p0
.end method
