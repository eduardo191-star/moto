.class public Lcom/android/server/ranging/DeviceConfigFacade;
.super Ljava/lang/Object;
.source "DeviceConfigFacade.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mRttRangingRequestDelay:I

.field private mTechnologyPreferenceList:[Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$rnGdqc8B-PeSnLRGSgQfzQ5zQQg(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 2

    .line 40
    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$tYLuaX0LI5eGL28HjG9LJVJdC-M(Lcom/android/server/ranging/DeviceConfigFacade;Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/DeviceConfigFacade;->lambda$new$1(Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Landroid/content/Context;)V
    .registers 3

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p2, p0, Lcom/android/server/ranging/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 37
    invoke-direct {p0}, Lcom/android/server/ranging/DeviceConfigFacade;->updateDeviceConfigFlags()V

    .line 38
    new-instance p2, Lcom/android/server/ranging/DeviceConfigFacade$$ExternalSyntheticLambda0;

    invoke-direct {p2, p1}, Lcom/android/server/ranging/DeviceConfigFacade$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    new-instance p1, Lcom/android/server/ranging/DeviceConfigFacade$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/DeviceConfigFacade$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/DeviceConfigFacade;)V

    const-string p0, "uwb"

    invoke-static {p0, p2, p1}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    return-void
.end method

.method private static getDeviceConfigStringArray(Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;
    .registers 4

    .line 49
    const-string v0, "uwb"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/provider/DeviceConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_a

    return-object p1

    .line 53
    :cond_a
    const-string p1, " , "

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$new$1(Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 42
    invoke-direct {p0}, Lcom/android/server/ranging/DeviceConfigFacade;->updateDeviceConfigFlags()V

    return-void
.end method

.method private updateDeviceConfigFlags()V
    .registers 5

    .line 57
    iget-object v0, p0, Lcom/android/server/ranging/DeviceConfigFacade;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_35

    .line 58
    iget-object v0, p0, Lcom/android/server/ranging/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 60
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f010001

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 58
    const-string v1, "technology_preference_list"

    invoke-static {v1, v0}, Lcom/android/server/ranging/DeviceConfigFacade;->getDeviceConfigStringArray(Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ranging/DeviceConfigFacade;->mTechnologyPreferenceList:[Ljava/lang/String;

    .line 63
    iget-object v0, p0, Lcom/android/server/ranging/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 65
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030011

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 63
    const-string v1, "uwb"

    const-string v2, "rtt_ranging_request_delay"

    invoke-static {v1, v2, v0}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/server/ranging/DeviceConfigFacade;->mRttRangingRequestDelay:I

    return-void

    .line 70
    :cond_35
    const-string v0, "RTT"

    .line 71
    const-string v1, "RSSI"

    const-string v2, "UWB"

    const-string v3, "CS"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 72
    iput-object v0, p0, Lcom/android/server/ranging/DeviceConfigFacade;->mTechnologyPreferenceList:[Ljava/lang/String;

    const/16 v0, 0x3e8

    .line 74
    iput v0, p0, Lcom/android/server/ranging/DeviceConfigFacade;->mRttRangingRequestDelay:I

    return-void
.end method


# virtual methods
.method public getRttRangingRequestDelay()I
    .registers 1

    .line 83
    iget p0, p0, Lcom/android/server/ranging/DeviceConfigFacade;->mRttRangingRequestDelay:I

    return p0
.end method

.method public getTechnologyPreferenceList()[Ljava/lang/String;
    .registers 1

    .line 79
    iget-object p0, p0, Lcom/android/server/ranging/DeviceConfigFacade;->mTechnologyPreferenceList:[Ljava/lang/String;

    return-object p0
.end method
