.class public Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;
.super Ljava/lang/Object;
.source "ReadyForPolicy.java"


# static fields
.field public static final READY_FOR_RESTRICTIONS_BYOD:Ljava/util/Set;


# instance fields
.field private isReceiverRegistred:Z

.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mFilter:Landroid/content/IntentFilter;

.field private final mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mReceiver:Landroid/content/BroadcastReceiver;

.field private final mUserManager:Landroid/os/UserManager;


# direct methods
.method static bridge synthetic -$$Nest$msetByodRestrictions(Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setByodRestrictions(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smslogd(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 39
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x6

    .line 41
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    .line 42
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x7

    .line 43
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Integer;

    move-result-object v1

    .line 40
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->READY_FOR_RESTRICTIONS_BYOD:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;Landroid/os/UserManager;)V
    .registers 7

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$1;-><init>(Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 85
    iput-object p1, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mContext:Landroid/content/Context;

    .line 86
    iput-object p2, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    .line 87
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mFilter:Landroid/content/IntentFilter;

    const/16 p2, 0x3e7

    .line 88
    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 89
    const-string p2, "android.intent.action.MANAGED_PROFILE_UNAVAILABLE"

    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 90
    const-string p2, "android.intent.action.MANAGED_PROFILE_AVAILABLE"

    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 91
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 92
    iput-object p3, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    const/4 p1, 0x0

    .line 93
    iput-boolean p1, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->isReceiverRegistred:Z

    .line 94
    iput-object p4, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 95
    iput-object p5, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mUserManager:Landroid/os/UserManager;

    .line 97
    invoke-virtual {p3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->handleWorkProfileReceiver(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private allByodRestrictionsRevoked(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 6

    .line 777
    sget-object v0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->READY_FOR_RESTRICTIONS_BYOD:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    :goto_7
    move v2, v1

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v2, :cond_21

    .line 778
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0, v2, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getRestriction(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result v2

    if-nez v2, :cond_21

    goto :goto_7

    :cond_21
    const/4 v2, 0x0

    goto :goto_8

    :cond_23
    return v2
.end method

.method private convertStateToValue(Z)I
    .registers 2

    .line 0
    xor-int/lit8 p0, p1, 0x1

    return p0
.end method

.method private enforceReadyForSupport()V
    .registers 2

    .line 600
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->isReadyForSupported()Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 601
    :cond_7
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Device does not have support to readyFor."

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getClipboardProperty()Ljava/lang/String;
    .registers 3

    .line 742
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getDesktopMaxScreenTimeoutProperty()Ljava/lang/String;
    .registers 3

    .line 713
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 714
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    .line 713
    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getDesktopModeProperty()Ljava/lang/String;
    .registers 3

    .line 722
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda7;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda7;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getDisplayProperty()Ljava/lang/String;
    .registers 3

    .line 693
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda17;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda17;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getFileTransferProperty()Ljava/lang/String;
    .registers 3

    .line 701
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda14;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda14;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getGameModeProperty()Ljava/lang/String;
    .registers 3

    .line 734
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda13;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda13;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getMirrorModeProperty()Ljava/lang/String;
    .registers 3

    .line 738
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getPowerSaveSecMaxProperty()Ljava/lang/String;
    .registers 3

    .line 709
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getRDPProperty()Ljava/lang/String;
    .registers 3

    .line 697
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda4;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getReadyForAllProperty()Ljava/lang/String;
    .registers 3

    .line 746
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda10;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda10;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getReadyForCrossControlProperty()Ljava/lang/String;
    .registers 3

    .line 755
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 756
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda8;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda8;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    .line 755
    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getReadyForPcLockProperty()Ljava/lang/String;
    .registers 3

    .line 750
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 751
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda6;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda6;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    .line 750
    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getShareMobileDataProperty()Ljava/lang/String;
    .registers 3

    .line 705
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda12;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda12;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getStreamingProperty()Ljava/lang/String;
    .registers 3

    .line 718
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda15;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda15;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getTvModeProperty()Ljava/lang/String;
    .registers 3

    .line 726
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda5;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getVideoChatModeProperty()Ljava/lang/String;
    .registers 3

    .line 730
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda9;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda9;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getW365StateProperty()Ljava/lang/String;
    .registers 3

    .line 760
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda11;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda11;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getWebcamProperty()Ljava/lang/String;
    .registers 3

    .line 689
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda16;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$$ExternalSyntheticLambda16;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private handleWorkProfileReceiver(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 9

    .line 807
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isByod()Z

    move-result v0

    if-eqz v0, :cond_35

    .line 809
    iget-boolean v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->isReceiverRegistred:Z

    if-nez v0, :cond_21

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->isAnyByodRestrictionEnforced(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 810
    iget-object v1, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    iget-object v3, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mFilter:Landroid/content/IntentFilter;

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 811
    iput-boolean v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->isReceiverRegistred:Z

    .line 815
    :cond_21
    iget-boolean v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->isReceiverRegistred:Z

    if-eqz v0, :cond_35

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->allByodRestrictionsRevoked(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p1

    if-eqz p1, :cond_35

    .line 816
    iget-object p1, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 p1, 0x0

    .line 817
    iput-boolean p1, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->isReceiverRegistred:Z

    :cond_35
    return-void
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 772
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isAnyByodRestrictionEnforced(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 6

    .line 785
    sget-object v0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->READY_FOR_RESTRICTIONS_BYOD:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_7
    move v2, v1

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-nez v2, :cond_20

    .line 786
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0, v2, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getRestriction(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result v2

    if-eqz v2, :cond_7

    :cond_20
    const/4 v2, 0x1

    goto :goto_8

    :cond_22
    return v2
.end method

.method private isReadyForSupported()Z
    .registers 3

    .line 610
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    if-eqz p0, :cond_c

    .line 611
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->isSupported()Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    .line 613
    :goto_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isReadyForSupported: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return p0
.end method

.method private putRestrictionSetting(Ljava/lang/String;I)V
    .registers 5

    .line 576
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 580
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 583
    :try_start_b
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putGlobalSettingInt(Ljava/lang/String;I)V
    :try_end_10
    .catchall {:try_start_b .. :try_end_10} :catchall_14

    .line 585
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_14
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 586
    throw p0
.end method

.method private putRestrictionSetting(Ljava/lang/String;Z)V
    .registers 5

    .line 561
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 565
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 568
    :try_start_b
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->convertStateToValue(Z)I

    move-result p2

    .line 569
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putGlobalSettingInt(Ljava/lang/String;I)V
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_18

    .line 571
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_18
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 572
    throw p0
.end method

.method private safeReadyForServiceInvoker(Ljava/util/function/Supplier;)Ljava/lang/String;
    .registers 2

    .line 679
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    if-eqz p0, :cond_b

    .line 680
    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 682
    :cond_b
    const-string p0, "Couldn\'t find MotoDevicePolicyAdapterService"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogw(Ljava/lang/String;)V

    .line 684
    const-string p0, ""

    return-object p0
.end method

.method private setByodRestrictions(Z)V
    .registers 4

    .line 792
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 793
    iget-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAppStreaming:Z

    if-eqz v1, :cond_11

    .line 794
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getStreamingProperty()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 797
    :cond_11
    iget-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDisplayConnectionDisabled:Z

    if-eqz v1, :cond_1c

    .line 798
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getDisplayProperty()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 801
    :cond_1c
    iget-boolean v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDesktopModeDisabled:Z

    if-eqz v0, :cond_27

    .line 802
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getDesktopModeProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    :cond_27
    return-void
.end method

.method private setReadyForAppStreamingDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 397
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForAppStreamingDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 399
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAppStreaming:Z

    if-ne v0, p1, :cond_1e

    .line 400
    const-string p0, "setReadyForAppStreamingDisabled new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    :cond_1e
    if-eqz p1, :cond_3e

    .line 404
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isByod()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 405
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mUserManager:Landroid/os/UserManager;

    iget-object v1, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedUserHandle(Landroid/content/Context;)Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/UserManager;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_45

    .line 406
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getStreamingProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    goto :goto_45

    .line 409
    :cond_3e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getStreamingProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 412
    :cond_45
    :goto_45
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAppStreaming:Z

    return-void
.end method

.method private setReadyForClipboardDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 493
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForClipboardDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 495
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForClipboardDisabled:Z

    if-ne v0, p1, :cond_1e

    .line 496
    const-string p0, "setReadyForClipboardDisabled new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 500
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getClipboardProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 502
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForClipboardDisabled:Z

    return-void
.end method

.method private setReadyForCrossControlDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForCrossControlDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 537
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForCrossControlDisabled:Z

    if-ne v0, p1, :cond_1e

    .line 538
    const-string p0, "setReadyForCrossControlDisabled new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 542
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getReadyForCrossControlProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 544
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForCrossControlDisabled:Z

    return-void
.end method

.method private setReadyForDesktopModeDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 417
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForDesktopModeDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 419
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDesktopModeDisabled:Z

    if-ne v0, p1, :cond_1e

    .line 420
    const-string p0, "setReadyForDesktopModeDisabled new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    :cond_1e
    if-eqz p1, :cond_3e

    .line 424
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isByod()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 425
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mUserManager:Landroid/os/UserManager;

    iget-object v1, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedUserHandle(Landroid/content/Context;)Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/UserManager;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_45

    .line 426
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getDesktopModeProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    goto :goto_45

    .line 429
    :cond_3e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getDesktopModeProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 432
    :cond_45
    :goto_45
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDesktopModeDisabled:Z

    return-void
.end method

.method private setReadyForFileTransferDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForFileTransferDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 333
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForFileTransfer:Z

    if-ne v0, p1, :cond_1e

    .line 334
    const-string p0, "setReadyForFileTransfer new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 338
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getFileTransferProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 340
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForFileTransfer:Z

    return-void
.end method

.method private setReadyForGameModeDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 465
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForGameModeDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 467
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForGameModeDisabled:Z

    if-ne v0, p1, :cond_1e

    .line 468
    const-string p0, "setReadyForGameModeDisabled new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 472
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getGameModeProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 474
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForGameModeDisabled:Z

    return-void
.end method

.method private setReadyForMirrorModeDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForMirrorModeDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 481
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForMirrorModeDisabled:Z

    if-ne v0, p1, :cond_1e

    .line 482
    const-string p0, "setReadyForMirrorModeDisabled new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 486
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getMirrorModeProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 488
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForMirrorModeDisabled:Z

    return-void
.end method

.method private setReadyForPcAllDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 507
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForPcAllDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 509
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAllDisabled:Z

    if-ne v0, p1, :cond_1e

    .line 510
    const-string p0, "setReadyForPcAllDisabled new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 514
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getReadyForAllProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 516
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAllDisabled:Z

    return-void
.end method

.method private setReadyForPcLockDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 521
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForPcLockDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 523
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForPcLockDisabled:Z

    if-ne v0, p1, :cond_1e

    .line 524
    const-string p0, "setReadyForPcLockDisabled new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 528
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getReadyForPcLockProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 530
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForPcLockDisabled:Z

    return-void
.end method

.method private setReadyForRemoteAccessDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 344
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForRemoteAccessDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 346
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForRemoteAccessDisabled:Z

    if-ne v0, p1, :cond_1e

    .line 347
    const-string p0, "setReadyForRemoteAccessDisabled new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 351
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getRDPProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 353
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForRemoteAccessDisabled:Z

    return-void
.end method

.method private setReadyForShareMobileDataDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 318
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForShareMobileDataDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 320
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForShareMobileData:Z

    if-ne v0, p1, :cond_1e

    .line 321
    const-string p0, "setReadyForShareMobileData new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 325
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getShareMobileDataProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 327
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForShareMobileData:Z

    return-void
.end method

.method private setReadyForTvModeDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 437
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForTvModeDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 439
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForTvModeDisabled:Z

    if-ne v0, p1, :cond_1e

    .line 440
    const-string p0, "setReadyForTvModeDisabled new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 444
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getTvModeProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 446
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForTvModeDisabled:Z

    return-void
.end method

.method private setReadyForVideoChatModeDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 451
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForVideoChatModeDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 453
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForVideoChatModeDisabled:Z

    if-ne v0, p1, :cond_1e

    .line 454
    const-string p0, "setReadyForVideoChatModeDisabled new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 458
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getVideoChatModeProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 460
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForVideoChatModeDisabled:Z

    return-void
.end method

.method private setReadyForW365ModeState(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 548
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForW365ModeState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 550
    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForW365ModeState:I

    if-ne v0, p1, :cond_1e

    .line 551
    const-string p0, "setReadyForW365ModeState new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 555
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getW365StateProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    .line 557
    iput p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForW365ModeState:I

    return-void
.end method

.method private setReadyForWebcamDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 305
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForWebcamDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 307
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForWebcam:Z

    if-ne v0, p1, :cond_1e

    .line 308
    const-string p0, "setReadyForWebcam new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 312
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getWebcamProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 314
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForWebcam:Z

    return-void
.end method

.method private static slogd(Ljava/lang/String;)V
    .registers 2

    .line 590
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 591
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private static slogw(Ljava/lang/String;)V
    .registers 2

    .line 596
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public checkReadyForLicense(I)V
    .registers 4

    packed-switch p1, :pswitch_data_9e

    .line 673
    :pswitch_3
    new-instance p0, Ljava/security/InvalidParameterException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ReadyForPolicyManager.checkLicense: Invalid restriction: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 670
    :pswitch_1a
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_cross_control"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto/16 :goto_9c

    .line 667
    :pswitch_23
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_pc_lock"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto/16 :goto_9c

    .line 664
    :pswitch_2c
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_pc_all"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto/16 :goto_9c

    .line 661
    :pswitch_35
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_pc_clipboard"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto :goto_9c

    .line 658
    :pswitch_3d
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_mirror_mode"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto :goto_9c

    .line 655
    :pswitch_45
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_w365_mode"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto :goto_9c

    .line 647
    :pswitch_4d
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_game_mode"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto :goto_9c

    .line 644
    :pswitch_55
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_video_chat_mode"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto :goto_9c

    .line 641
    :pswitch_5d
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_tv_mode"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto :goto_9c

    .line 638
    :pswitch_65
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_desktop_mode"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto :goto_9c

    .line 635
    :pswitch_6d
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_app_streaming"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto :goto_9c

    .line 632
    :pswitch_75
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_display"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto :goto_9c

    .line 629
    :pswitch_7d
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_mobile_desktop"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto :goto_9c

    .line 626
    :pswitch_85
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_file_transfer"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto :goto_9c

    .line 623
    :pswitch_8d
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_share_mobile_data"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto :goto_9c

    .line 620
    :pswitch_95
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    const-string p1, "ready_for_webcam"

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    :goto_9c
    return-void

    nop

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_95
        :pswitch_8d
        :pswitch_85
        :pswitch_7d
        :pswitch_75
        :pswitch_3
        :pswitch_6d
        :pswitch_65
        :pswitch_5d
        :pswitch_55
        :pswitch_4d
        :pswitch_45
        :pswitch_3d
        :pswitch_35
        :pswitch_2c
        :pswitch_23
        :pswitch_1a
        :pswitch_45
    .end packed-switch
.end method

.method public getRestriction(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 4

    packed-switch p1, :pswitch_data_92

    .line 228
    :pswitch_3
    new-instance p0, Ljava/security/InvalidParameterException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ReadyForPolicyManager.get: Invalid restriction: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 225
    :pswitch_1a
    const-string p0, "isReadyForCrossControlDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 226
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForCrossControlDisabled:Z

    return p0

    .line 222
    :pswitch_22
    const-string p0, "isReadyForPcLockDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 223
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForPcLockDisabled:Z

    return p0

    .line 219
    :pswitch_2a
    const-string p0, "isReadyForAllDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 220
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAllDisabled:Z

    return p0

    .line 216
    :pswitch_32
    const-string p0, "isReadyForClipboardDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 217
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForClipboardDisabled:Z

    return p0

    .line 213
    :pswitch_3a
    const-string p0, "isReadyForMirrorModeDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 214
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForMirrorModeDisabled:Z

    return p0

    .line 210
    :pswitch_42
    const-string p0, "isReadyForGameModeDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 211
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForGameModeDisabled:Z

    return p0

    .line 207
    :pswitch_4a
    const-string p0, "isReadyForVideoChatModeDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 208
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForVideoChatModeDisabled:Z

    return p0

    .line 204
    :pswitch_52
    const-string p0, "isReadyForTvModeDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 205
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForTvModeDisabled:Z

    return p0

    .line 201
    :pswitch_5a
    const-string p0, "isReadyForDesktopModeDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 202
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDesktopModeDisabled:Z

    return p0

    .line 198
    :pswitch_62
    const-string p0, "isReadyForAppStreamingDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 199
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAppStreaming:Z

    return p0

    .line 195
    :pswitch_6a
    const-string p0, "isReadyForDisplayConnectionDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 196
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDisplayConnectionDisabled:Z

    return p0

    .line 192
    :pswitch_72
    const-string p0, "isReadyForRemoteAccessDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 193
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForRemoteAccessDisabled:Z

    return p0

    .line 189
    :pswitch_7a
    const-string p0, "isReadyForFileTransferDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 190
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForFileTransfer:Z

    return p0

    .line 186
    :pswitch_82
    const-string p0, "isReadyForShareMobileDataDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 187
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForShareMobileData:Z

    return p0

    .line 183
    :pswitch_8a
    const-string p0, "isReadyForWebcamDisabled... "

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 184
    iget-boolean p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForWebcam:Z

    return p0

    :pswitch_data_92
    .packed-switch 0x0
        :pswitch_8a
        :pswitch_82
        :pswitch_7a
        :pswitch_72
        :pswitch_6a
        :pswitch_3
        :pswitch_62
        :pswitch_5a
        :pswitch_52
        :pswitch_4a
        :pswitch_42
        :pswitch_3
        :pswitch_3a
        :pswitch_32
        :pswitch_2a
        :pswitch_22
        :pswitch_1a
    .end packed-switch
.end method

.method public resetAppStreaming()V
    .registers 3

    .line 261
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getStreamingProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetClipboard()V
    .registers 3

    .line 285
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getClipboardProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetDesktopMode()V
    .registers 3

    .line 265
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getDesktopModeProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetDisplay()V
    .registers 3

    .line 238
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getDisplayProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetFileTransfer()V
    .registers 3

    .line 257
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getFileTransferProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetGameMode()V
    .registers 3

    .line 277
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getGameModeProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetMirrorMode()V
    .registers 3

    .line 281
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getMirrorModeProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetMobileDesktop()V
    .registers 3

    .line 234
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getRDPProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetReadyForAll()V
    .registers 3

    .line 289
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getReadyForAllProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetReadyForCrossControl()V
    .registers 3

    .line 297
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getReadyForCrossControlProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetReadyForPcLock()V
    .registers 3

    .line 293
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getReadyForPcLockProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetScreenTimeout()V
    .registers 3

    .line 242
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getPowerSaveSecMaxProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    .line 244
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getDesktopMaxScreenTimeoutProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    return-void
.end method

.method public resetShareMobileData()V
    .registers 3

    .line 253
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getShareMobileDataProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetTvMode()V
    .registers 3

    .line 269
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getTvModeProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetVideoChatMode()V
    .registers 3

    .line 273
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getVideoChatModeProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public resetW365ModeState()V
    .registers 3

    .line 301
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getW365StateProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    return-void
.end method

.method public resetWebcam()V
    .registers 3

    .line 249
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getWebcamProperty()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    return-void
.end method

.method public setReadyForDisplayConnectionDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 357
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForDisplayConnectionDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 359
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDisplayConnectionDisabled:Z

    if-ne v0, p1, :cond_1e

    .line 360
    const-string p0, "setReadyForDisplayConnectionDisabled new value is equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    :cond_1e
    if-eqz p1, :cond_3e

    .line 364
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isByod()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 365
    iget-object v0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mUserManager:Landroid/os/UserManager;

    iget-object v1, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedUserHandle(Landroid/content/Context;)Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/UserManager;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_45

    .line 366
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getDisplayProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    goto :goto_45

    .line 369
    :cond_3e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getDisplayProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 372
    :cond_45
    :goto_45
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDisplayConnectionDisabled:Z

    return-void
.end method

.method public setReadyForScreenTimeout(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setReadyForScreenTimeout: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    .line 378
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->enforceReadyForSupport()V

    if-ltz p1, :cond_34

    .line 384
    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForScreenTimeout:I

    if-ne v0, p1, :cond_23

    .line 385
    const-string p0, "setReadyForScreenTimeout new value equals to old one"

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 389
    :cond_23
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getPowerSaveSecMaxProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    .line 390
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getDesktopMaxScreenTimeoutProperty()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    .line 392
    iput p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForScreenTimeout:I

    return-void

    .line 381
    :cond_34
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Timeout value can\'t be negative."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setRestriction(IILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 165
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->enforceReadyForSupport()V

    const/4 v0, 0x5

    if-eq p1, v0, :cond_25

    const/16 v0, 0x11

    if-ne p1, v0, :cond_e

    .line 172
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForW365ModeState(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_28

    .line 175
    :cond_e
    new-instance p0, Ljava/security/InvalidParameterException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "ReadyForPolicyManager.set: Invalid restriction: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 169
    :cond_25
    invoke-virtual {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForScreenTimeout(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    :goto_28
    return-void
.end method

.method public setRestriction(IZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 4

    .line 102
    invoke-direct {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->enforceReadyForSupport()V

    packed-switch p1, :pswitch_data_6a

    .line 156
    :pswitch_6
    new-instance p0, Ljava/security/InvalidParameterException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "ReadyForPolicyManager.set: Invalid restriction: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 148
    :pswitch_1d
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForCrossControlDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 145
    :pswitch_21
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForPcLockDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 142
    :pswitch_25
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForPcAllDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 139
    :pswitch_29
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForClipboardDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 136
    :pswitch_2d
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForMirrorModeDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 151
    :pswitch_31
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "setRestriction: The READY_FOR_W365_MODE_DISABLED restriction is not available anymore, please use the new READY_FOR_W365_MODE_STATE restriction alongside the getRestrictionState method."

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 133
    :pswitch_39
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForGameModeDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 130
    :pswitch_3d
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForVideoChatModeDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 127
    :pswitch_41
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForTvModeDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 124
    :pswitch_45
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForDesktopModeDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 121
    :pswitch_49
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForAppStreamingDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 118
    :pswitch_4d
    invoke-virtual {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForDisplayConnectionDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 115
    :pswitch_51
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForRemoteAccessDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 112
    :pswitch_55
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForFileTransferDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 109
    :pswitch_59
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForShareMobileDataDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_60

    .line 106
    :pswitch_5d
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setReadyForWebcamDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 160
    :goto_60
    iget-object p1, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->handleWorkProfileReceiver(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_5d
        :pswitch_59
        :pswitch_55
        :pswitch_51
        :pswitch_4d
        :pswitch_6
        :pswitch_49
        :pswitch_45
        :pswitch_41
        :pswitch_3d
        :pswitch_39
        :pswitch_31
        :pswitch_2d
        :pswitch_29
        :pswitch_25
        :pswitch_21
        :pswitch_1d
    .end packed-switch
.end method
