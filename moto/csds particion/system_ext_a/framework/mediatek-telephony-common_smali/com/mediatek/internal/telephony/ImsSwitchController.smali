.class public Lcom/mediatek/internal/telephony/ImsSwitchController;
.super Landroid/os/Handler;
.source "ImsSwitchController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/ImsSwitchController$ImsServiceDeathRecipient;,
        Lcom/mediatek/internal/telephony/ImsSwitchController$RadioPowerInterface;
    }
.end annotation


# static fields
.field private static final blacklist BIND_IMS_SERVICE_DELAY_IN_MILLIS:I = 0x7d0

.field static final blacklist LOG_TAG:Ljava/lang/String; = "ImsSwitchController"

.field private static blacklist mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;


# instance fields
.field private blacklist mBindImsServiceRunnable:Ljava/lang/Runnable;

.field private blacklist mCi:[Lcom/android/internal/telephony/CommandsInterface;

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mDeathRecipient:Lcom/mediatek/internal/telephony/ImsSwitchController$ImsServiceDeathRecipient;

.field private blacklist mPhoneCount:I

.field private blacklist mRadioPowerIf:Lcom/mediatek/internal/telephony/ImsSwitchController$RadioPowerInterface;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmBindImsServiceRunnable(Lcom/mediatek/internal/telephony/ImsSwitchController;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mBindImsServiceRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmContext(Lcom/mediatek/internal/telephony/ImsSwitchController;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mcheckAndBindImsService(Lcom/mediatek/internal/telephony/ImsSwitchController;I)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/ImsSwitchController;->checkAndBindImsService(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetmMtkImsService()Lcom/mediatek/ims/internal/IMtkImsService;
    .registers 1

    sget-object v0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfputmMtkImsService(Lcom/mediatek/ims/internal/IMtkImsService;)V
    .registers 1

    sput-object p0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smlog(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/mediatek/internal/telephony/ImsSwitchController;->log(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 62
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    return-void
.end method

.method constructor blacklist <init>(Landroid/content/Context;I[Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneCount"    # I
    .param p3, "ci"    # [Lcom/android/internal/telephony/CommandsInterface;

    .line 68
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 64
    new-instance v0, Lcom/mediatek/internal/telephony/ImsSwitchController$ImsServiceDeathRecipient;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/ImsSwitchController$ImsServiceDeathRecipient;-><init>(Lcom/mediatek/internal/telephony/ImsSwitchController;Lcom/mediatek/internal/telephony/ImsSwitchController$ImsServiceDeathRecipient-IA;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mDeathRecipient:Lcom/mediatek/internal/telephony/ImsSwitchController$ImsServiceDeathRecipient;

    .line 156
    new-instance v0, Lcom/mediatek/internal/telephony/ImsSwitchController$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/ImsSwitchController$1;-><init>(Lcom/mediatek/internal/telephony/ImsSwitchController;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mBindImsServiceRunnable:Ljava/lang/Runnable;

    .line 69
    const-string v0, "Initialize ImsSwitchController enter"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/ImsSwitchController;->log(Ljava/lang/String;)V

    .line 70
    iput-object p1, p0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mContext:Landroid/content/Context;

    .line 71
    iput-object p3, p0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    .line 72
    iput p2, p0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mPhoneCount:I

    .line 74
    const-string v0, "persist.vendor.ims_support"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 75
    new-instance v0, Lcom/mediatek/internal/telephony/ImsSwitchController$RadioPowerInterface;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/ImsSwitchController$RadioPowerInterface;-><init>(Lcom/mediatek/internal/telephony/ImsSwitchController;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mRadioPowerIf:Lcom/mediatek/internal/telephony/ImsSwitchController$RadioPowerInterface;

    .line 76
    const-string v0, "ImsSwitchController"

    iget-object v1, p0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mRadioPowerIf:Lcom/mediatek/internal/telephony/ImsSwitchController$RadioPowerInterface;

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/RadioManager;->registerForRadioPowerChange(Ljava/lang/String;Lcom/mediatek/internal/telephony/IRadioPower;)V

    .line 77
    sget-object v0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    if-nez v0, :cond_41

    .line 78
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/ImsSwitchController;->checkAndBindImsService(I)Z

    .line 81
    :cond_41
    return-void
.end method

.method private blacklist checkAndBindImsService(I)Z
    .registers 5
    .param p1, "phoneId"    # I

    .line 127
    const-string v0, "mtkIms"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 128
    .local v0, "b":Landroid/os/IBinder;
    const/4 v1, 0x0

    if-eqz v0, :cond_31

    .line 130
    :try_start_9
    iget-object v2, p0, Lcom/mediatek/internal/telephony/ImsSwitchController;->mDeathRecipient:Lcom/mediatek/internal/telephony/ImsSwitchController$ImsServiceDeathRecipient;

    invoke-interface {v0, v2, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_e} :catch_2f

    .line 133
    nop

    .line 137
    invoke-static {v0}, Lcom/mediatek/ims/internal/IMtkImsService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/ims/internal/IMtkImsService;

    move-result-object v1

    sput-object v1, Lcom/mediatek/internal/telephony/ImsSwitchController;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    .line 138
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkAndBindImsService: mMtkImsService = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/mediatek/internal/telephony/ImsSwitchController;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/ImsSwitchController;->log(Ljava/lang/String;)V

    .line 139
    const/4 v1, 0x1

    return v1

    .line 131
    :catch_2f
    move-exception v2

    .line 132
    .local v2, "e":Landroid/os/RemoteException;
    return v1

    .line 135
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_31
    return v1
.end method

.method private static blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p0, "s"    # Ljava/lang/String;

    .line 184
    const-string v0, "ImsSwitchController"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    return-void
.end method
