.class public Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;
.super Ljava/lang/Object;
.source "CapabilitySwitch.java"


# static fields
.field private static blacklist DBG:Z = false

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "CapaSwitch"

.field private static final blacklist capability_switch_policy:I

.field private static blacklist mContext:Landroid/content/Context;

.field private static blacklist mDataSubSelector:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

.field private static blacklist mInstance:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 24
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->DBG:Z

    .line 26
    const/4 v1, 0x0

    sput-object v1, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->mInstance:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    .line 27
    sput-object v1, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->mContext:Landroid/content/Context;

    .line 29
    sput-object v1, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->mDataSubSelector:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    .line 31
    nop

    .line 32
    const-string v1, "persist.vendor.mtk_sim_switch_policy"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->capability_switch_policy:I

    .line 31
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "dataSubSelector"    # Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    sput-object p1, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->mContext:Landroid/content/Context;

    .line 43
    sput-object p2, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->mDataSubSelector:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    .line 44
    return-void
.end method

.method public static blacklist getInstance(Landroid/content/Context;Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "dataSubSelector"    # Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    .line 35
    sget-object v0, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->mInstance:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    if-nez v0, :cond_b

    .line 36
    new-instance v0, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;-><init>(Landroid/content/Context;Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)V

    sput-object v0, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->mInstance:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    .line 38
    :cond_b
    sget-object v0, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->mInstance:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    return-object v0
.end method

.method private static blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p0, "txt"    # Ljava/lang/String;

    .line 79
    sget-boolean v0, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->DBG:Z

    if-eqz v0, :cond_9

    .line 80
    const-string v0, "CapaSwitch"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    :cond_9
    return-void
.end method


# virtual methods
.method public blacklist getCapabilitySwitchPolicy()I
    .registers 2

    .line 75
    sget v0, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->capability_switch_policy:I

    return v0
.end method

.method public blacklist setCapability(I)Z
    .registers 11
    .param p1, "phoneId"    # I

    .line 47
    sget-object v0, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->mDataSubSelector:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->getPhoneNum()I

    move-result v0

    .line 48
    .local v0, "phoneNum":I
    new-array v1, v0, [I

    .line 49
    .local v1, "phoneRat":[I
    const/4 v2, 0x1

    .line 51
    .local v2, "isSwitchSuccess":Z
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->getMainCapabilityPhoneId()I

    move-result v3

    .line 52
    .local v3, "curr3GSim":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setCapability: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", current 3G Sim = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->log(Ljava/lang/String;)V

    .line 54
    invoke-static {}, Lcom/android/internal/telephony/ProxyController;->getInstance()Lcom/android/internal/telephony/ProxyController;

    move-result-object v4

    .line 56
    .local v4, "proxyController":Lcom/android/internal/telephony/ProxyController;
    new-array v5, v0, [Landroid/telephony/RadioAccessFamily;

    .line 57
    .local v5, "rat":[Landroid/telephony/RadioAccessFamily;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_34
    if-ge v6, v0, :cond_51

    .line 58
    if-ne p1, v6, :cond_3f

    .line 59
    invoke-virtual {v4}, Lcom/android/internal/telephony/ProxyController;->getMaxRafSupported()I

    move-result v7

    aput v7, v1, v6

    goto :goto_45

    .line 61
    :cond_3f
    invoke-virtual {v4}, Lcom/android/internal/telephony/ProxyController;->getMinRafSupported()I

    move-result v7

    aput v7, v1, v6

    .line 63
    :goto_45
    new-instance v7, Landroid/telephony/RadioAccessFamily;

    aget v8, v1, v6

    invoke-direct {v7, v6, v8}, Landroid/telephony/RadioAccessFamily;-><init>(II)V

    aput-object v7, v5, v6

    .line 57
    add-int/lit8 v6, v6, 0x1

    goto :goto_34

    .line 66
    .end local v6    # "i":I
    :cond_51
    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/ProxyController;->setRadioCapability([Landroid/telephony/RadioAccessFamily;)Z

    move-result v6

    if-nez v6, :cond_70

    .line 67
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Set phone rat fail!!! MaxPhoneRat="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget v7, v1, p1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->log(Ljava/lang/String;)V

    .line 68
    const/4 v2, 0x0

    .line 71
    :cond_70
    return v2
.end method
