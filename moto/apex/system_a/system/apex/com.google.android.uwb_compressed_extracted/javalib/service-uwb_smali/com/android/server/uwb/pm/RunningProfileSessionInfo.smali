.class public Lcom/android/server/uwb/pm/RunningProfileSessionInfo;
.super Ljava/lang/Object;
.source "RunningProfileSessionInfo.java"


# instance fields
.field public final controleeInfo:Ljava/util/Optional;

.field public final oidOfProvisionedAdf:Lcom/android/server/uwb/util/ObjectIdentifier;

.field public final secureBlob:Ljava/util/Optional;

.field public final selectableOidsOfResponder:Ljava/util/Optional;

.field public final sharedPrimarySessionId:Ljava/util/Optional;

.field public final sharedPrimarySessionKeyInfo:Ljava/util/Optional;

.field public final uwbCapability:Lcom/android/server/uwb/secure/csml/UwbCapability;


# direct methods
.method private constructor <init>(Ljava/util/Optional;Lcom/android/server/uwb/secure/csml/UwbCapability;Lcom/android/server/uwb/util/ObjectIdentifier;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V
    .registers 8

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->controleeInfo:Ljava/util/Optional;

    .line 66
    iput-object p2, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->uwbCapability:Lcom/android/server/uwb/secure/csml/UwbCapability;

    .line 67
    iput-object p3, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->oidOfProvisionedAdf:Lcom/android/server/uwb/util/ObjectIdentifier;

    .line 68
    iput-object p4, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->selectableOidsOfResponder:Ljava/util/Optional;

    .line 69
    iput-object p5, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->sharedPrimarySessionId:Ljava/util/Optional;

    .line 70
    iput-object p6, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->sharedPrimarySessionKeyInfo:Ljava/util/Optional;

    .line 71
    iput-object p7, p0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->secureBlob:Ljava/util/Optional;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/Optional;Lcom/android/server/uwb/secure/csml/UwbCapability;Lcom/android/server/uwb/util/ObjectIdentifier;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Lcom/android/server/uwb/pm/RunningProfileSessionInfo-IA;)V
    .registers 9

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;-><init>(Ljava/util/Optional;Lcom/android/server/uwb/secure/csml/UwbCapability;Lcom/android/server/uwb/util/ObjectIdentifier;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    return-void
.end method
