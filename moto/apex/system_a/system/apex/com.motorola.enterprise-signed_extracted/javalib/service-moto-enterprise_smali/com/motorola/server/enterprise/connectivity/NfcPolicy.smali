.class public Lcom/motorola/server/enterprise/connectivity/NfcPolicy;
.super Ljava/lang/Object;
.source "NfcPolicy.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mNfcStateChangeBroadcastReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic -$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/connectivity/NfcPolicy;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleNfcStateChanged(Lcom/motorola/server/enterprise/connectivity/NfcPolicy;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->handleNfcStateChanged(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mslogd(Lcom/motorola/server/enterprise/connectivity/NfcPolicy;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const-class v0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->LOG_TAG:Ljava/lang/String;

    .line 104
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy$1;-><init>(Lcom/motorola/server/enterprise/connectivity/NfcPolicy;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->mNfcStateChangeBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 27
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->mContext:Landroid/content/Context;

    .line 28
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 29
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->wireNfcStateChangeBroadcastReceiver()V

    return-void
.end method

.method private getDefaultNFCAdapter()Landroid/nfc/NfcAdapter;
    .registers 3

    const/4 v0, 0x0

    .line 65
    :try_start_1
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    move-result-object v1

    if-nez v1, :cond_11

    .line 67
    const-string v1, "NFC not available"

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->slogd(Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_e} :catch_f

    return-object v0

    :catch_f
    move-exception v1

    goto :goto_12

    :cond_11
    return-object v1

    .line 72
    :goto_12
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private handleNfcStateChanged(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateNFC state received : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->slogd(Ljava/lang/String;)V

    .line 81
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->getDefaultNFCAdapter()Landroid/nfc/NfcAdapter;

    move-result-object p0

    if-nez p0, :cond_1b

    return-void

    .line 86
    :cond_1b
    iget p2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNfcPolicyState:I

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-ne p2, v1, :cond_2a

    const/4 p2, 0x3

    if-eq p1, p2, :cond_34

    if-eq p1, v0, :cond_34

    .line 88
    invoke-virtual {p0}, Landroid/nfc/NfcAdapter;->enable()Z

    goto :goto_34

    :cond_2a
    if-ne p2, v0, :cond_34

    if-eq p1, v1, :cond_34

    const/4 p2, 0x4

    if-eq p1, p2, :cond_34

    .line 92
    invoke-virtual {p0}, Landroid/nfc/NfcAdapter;->disable()Z

    :cond_34
    :goto_34
    return-void
.end method

.method private slogd(Ljava/lang/String;)V
    .registers 3

    .line 121
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 122
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private wireNfcStateChangeBroadcastReceiver()V
    .registers 4

    .line 98
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 99
    const-string v1, "android.nfc.action.ADAPTER_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 100
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->mNfcStateChangeBroadcastReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public getNFCState(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I
    .registers 2

    .line 33
    iget p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNfcPolicyState:I

    return p0
.end method

.method public setNFCState(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setNFCState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->slogd(Ljava/lang/String;)V

    .line 39
    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNfcPolicyState:I

    if-ne p1, v0, :cond_1e

    .line 40
    const-string p1, "New value equals to previous one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 44
    :cond_1e
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->getDefaultNFCAdapter()Landroid/nfc/NfcAdapter;

    move-result-object p0

    if-eqz p0, :cond_54

    const/4 v0, 0x1

    .line 50
    const-string v1, "Couldn\'t access NFC adapter"

    if-ne p1, v0, :cond_36

    .line 51
    invoke-virtual {p0}, Landroid/nfc/NfcAdapter;->enable()Z

    move-result p0

    if-eqz p0, :cond_30

    goto :goto_49

    .line 52
    :cond_30
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_36
    const/4 v0, 0x2

    if-ne p1, v0, :cond_46

    .line 54
    invoke-virtual {p0}, Landroid/nfc/NfcAdapter;->disable()Z

    move-result p0

    if-eqz p0, :cond_40

    goto :goto_49

    .line 55
    :cond_40
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_46
    const/4 p0, 0x3

    if-ne p1, p0, :cond_4c

    .line 59
    :goto_49
    iput p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNfcPolicyState:I

    return-void

    .line 57
    :cond_4c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid NFC Policy value"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 46
    :cond_54
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "NFC adapter not available"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
