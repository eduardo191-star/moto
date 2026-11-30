.class public Landroid/net/ConnectivityCallListenerService;
.super Landroid/telecom/InCallService;
.source "ConnectivityCallListenerService.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
.end annotation


# static fields
.field private static final blacklist APPLICATION_INFO_FLAGS:I = 0x0

.field private static final blacklist CAPABILITY_OPT_OUT_OF_PREMIUM_NETWORK:I = 0x200000

.field private static final blacklist DBG:Z

.field private static final blacklist TAG:Ljava/lang/String; = "ConnCallListenerSvc"


# instance fields
.field private final blacklist mCallUidMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mConnectivityManager:Landroid/net/ConnectivityManager;

.field private blacklist mPackageManager:Landroid/content/pm/PackageManager;

.field private blacklist mSupportOttNetworkSlicing:Z

.field private blacklist mTelecomManager:Landroid/telecom/TelecomManager;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 67
    const-string v0, "ConnCallListenerSvc"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/net/ConnectivityCallListenerService;->DBG:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 65
    invoke-direct {p0}, Landroid/telecom/InCallService;-><init>()V

    .line 75
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/ConnectivityCallListenerService;->mCallUidMap:Ljava/util/Map;

    return-void
.end method

.method private blacklist getUidFromCall(Landroid/telecom/PhoneAccountHandle;)I
    .registers 9
    .param p1, "accountHandle"    # Landroid/telecom/PhoneAccountHandle;

    .line 151
    invoke-virtual {p1}, Landroid/telecom/PhoneAccountHandle;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 152
    .local v0, "packageName":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/telecom/PhoneAccountHandle;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    .line 154
    .local v1, "userHandle":Landroid/os/UserHandle;
    const/4 v2, -0x1

    const-string v3, "ConnCallListenerSvc"

    if-nez v1, :cond_28

    .line 155
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PhoneAccountHandle has null UserHandle for package: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    return v2

    .line 161
    :cond_28
    :try_start_28
    iget-object v4, p0, Landroid/net/ConnectivityCallListenerService;->mPackageManager:Landroid/content/pm/PackageManager;

    const/4 v5, 0x0

    invoke-virtual {v4, v0, v5, v1}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    .line 163
    .local v4, "appInfo":Landroid/content/pm/ApplicationInfo;
    iget v2, v4, Landroid/content/pm/ApplicationInfo;->uid:I
    :try_end_31
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_28 .. :try_end_31} :catch_32

    return v2

    .line 164
    .end local v4    # "appInfo":Landroid/content/pm/ApplicationInfo;
    :catch_32
    move-exception v4

    .line 165
    .local v4, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Could not find package info for user "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " and package "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 167
    return v2
.end method

.method private blacklist handleOnCallAdded(Landroid/telecom/Call;)V
    .registers 11
    .param p1, "call"    # Landroid/telecom/Call;

    .line 215
    const-string v0, "ConnCallListenerSvc"

    if-eqz p1, :cond_79

    invoke-virtual {p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v1

    if-nez v1, :cond_b

    goto :goto_79

    .line 219
    :cond_b
    invoke-virtual {p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v1

    .line 221
    .local v1, "details":Landroid/telecom/Call$Details;
    invoke-virtual {v1}, Landroid/telecom/Call$Details;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v2

    .line 222
    .local v2, "handle":Landroid/telecom/PhoneAccountHandle;
    if-nez v2, :cond_1b

    .line 223
    const-string v3, "handleOnCallAdded: Ignoring call with null PhoneAccountHandle."

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    return-void

    .line 227
    :cond_1b
    invoke-direct {p0, v1, v2}, Landroid/net/ConnectivityCallListenerService;->isCallEligibleForSlicing(Landroid/telecom/Call$Details;Landroid/telecom/PhoneAccountHandle;)Z

    move-result v3

    if-nez v3, :cond_2b

    .line 228
    sget-boolean v3, Landroid/net/ConnectivityCallListenerService;->DBG:Z

    if-eqz v3, :cond_2a

    const-string v3, "handleOnCallAdded: slicing not allowed"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    :cond_2a
    return-void

    .line 232
    :cond_2b
    invoke-direct {p0, v2}, Landroid/net/ConnectivityCallListenerService;->getUidFromCall(Landroid/telecom/PhoneAccountHandle;)I

    move-result v3

    .line 233
    .local v3, "uid":I
    const/4 v4, -0x1

    if-ne v3, v4, :cond_38

    .line 234
    const-string v4, "handleOnCallAdded: Ignoring call with invalid UID for add."

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    return-void

    .line 237
    :cond_38
    invoke-virtual {v1}, Landroid/telecom/Call$Details;->getId()Ljava/lang/String;

    move-result-object v4

    .line 240
    .local v4, "callId":Ljava/lang/String;
    iget-object v5, p0, Landroid/net/ConnectivityCallListenerService;->mCallUidMap:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    xor-int/2addr v5, v6

    .line 242
    .local v5, "isFirstCallForUid":Z
    iget-object v7, p0, Landroid/net/ConnectivityCallListenerService;->mCallUidMap:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v4, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    if-eqz v5, :cond_78

    .line 246
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Processing transactional OTT onCallAdded for call ID with uid: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    iget-object v0, p0, Landroid/net/ConnectivityCallListenerService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v3, v6}, Landroid/net/ConnectivityManager;->onOttCallStateChanged(IZ)V

    .line 250
    :cond_78
    return-void

    .line 216
    .end local v1    # "details":Landroid/telecom/Call$Details;
    .end local v2    # "handle":Landroid/telecom/PhoneAccountHandle;
    .end local v3    # "uid":I
    .end local v4    # "callId":Ljava/lang/String;
    .end local v5    # "isFirstCallForUid":Z
    :cond_79
    :goto_79
    const-string v1, "handleOnCallAdded: Ignoring call with null call or details."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    return-void
.end method

.method private blacklist isCallEligibleForSlicing(Landroid/telecom/Call$Details;Landroid/telecom/PhoneAccountHandle;)Z
    .registers 7
    .param p1, "details"    # Landroid/telecom/Call$Details;
    .param p2, "handle"    # Landroid/telecom/PhoneAccountHandle;

    .line 177
    const v0, 0x8000

    invoke-virtual {p1, v0}, Landroid/telecom/Call$Details;->hasProperty(I)Z

    move-result v0

    const-string v1, "ConnCallListenerSvc"

    const/4 v2, 0x0

    if-nez v0, :cond_12

    .line 178
    const-string v0, "non transactional ott call, ignore slicing"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    return v2

    .line 185
    :cond_12
    iget-object v0, p0, Landroid/net/ConnectivityCallListenerService;->mTelecomManager:Landroid/telecom/TelecomManager;

    invoke-virtual {v0, p2}, Landroid/telecom/TelecomManager;->getPhoneAccount(Landroid/telecom/PhoneAccountHandle;)Landroid/telecom/PhoneAccount;

    move-result-object v0

    .line 190
    .local v0, "phoneAccount":Landroid/telecom/PhoneAccount;
    if-eqz v0, :cond_28

    .line 191
    const/high16 v3, 0x200000

    invoke-virtual {v0, v3}, Landroid/telecom/PhoneAccount;->hasCapabilities(I)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 192
    const-string v3, "opt out of slicing set"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    return v2

    .line 196
    :cond_28
    const/16 v1, 0x100

    invoke-virtual {p1, v1}, Landroid/telecom/Call$Details;->hasProperty(I)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_32

    .line 197
    return v3

    .line 200
    :cond_32
    if-eqz v0, :cond_3e

    .line 201
    const/16 v1, 0x800

    invoke-virtual {v0, v1}, Landroid/telecom/PhoneAccount;->hasCapabilities(I)Z

    move-result v1

    if-eqz v1, :cond_3e

    move v2, v3

    goto :goto_3f

    :cond_3e
    nop

    .line 200
    :goto_3f
    return v2
.end method


# virtual methods
.method public whitelist onCallAdded(Landroid/telecom/Call;)V
    .registers 4
    .param p1, "call"    # Landroid/telecom/Call;

    .line 107
    invoke-super {p0, p1}, Landroid/telecom/InCallService;->onCallAdded(Landroid/telecom/Call;)V

    .line 108
    sget-boolean v0, Landroid/net/ConnectivityCallListenerService;->DBG:Z

    const-string v1, "ConnCallListenerSvc"

    if-eqz v0, :cond_e

    const-string v0, "onCallAdded called"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    :cond_e
    iget-boolean v0, p0, Landroid/net/ConnectivityCallListenerService;->mSupportOttNetworkSlicing:Z

    if-nez v0, :cond_1c

    .line 111
    sget-boolean v0, Landroid/net/ConnectivityCallListenerService;->DBG:Z

    if-eqz v0, :cond_1b

    const-string v0, "ott network slicing feature is disabled"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    :cond_1b
    return-void

    .line 114
    :cond_1c
    invoke-direct {p0, p1}, Landroid/net/ConnectivityCallListenerService;->handleOnCallAdded(Landroid/telecom/Call;)V

    .line 115
    return-void
.end method

.method public whitelist onCallRemoved(Landroid/telecom/Call;)V
    .registers 7
    .param p1, "call"    # Landroid/telecom/Call;

    .line 119
    invoke-super {p0, p1}, Landroid/telecom/InCallService;->onCallRemoved(Landroid/telecom/Call;)V

    .line 120
    sget-boolean v0, Landroid/net/ConnectivityCallListenerService;->DBG:Z

    const-string v1, "ConnCallListenerSvc"

    if-eqz v0, :cond_e

    const-string v0, "onCallRemoved called"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    :cond_e
    iget-boolean v0, p0, Landroid/net/ConnectivityCallListenerService;->mSupportOttNetworkSlicing:Z

    if-nez v0, :cond_1c

    .line 123
    sget-boolean v0, Landroid/net/ConnectivityCallListenerService;->DBG:Z

    if-eqz v0, :cond_1b

    const-string v0, "ott network slicing feature is disabled"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    :cond_1b
    return-void

    .line 127
    :cond_1c
    if-eqz p1, :cond_6b

    invoke-virtual {p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v0

    if-nez v0, :cond_25

    goto :goto_6b

    .line 132
    :cond_25
    invoke-virtual {p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getId()Ljava/lang/String;

    move-result-object v0

    .line 133
    .local v0, "callId":Ljava/lang/String;
    iget-object v2, p0, Landroid/net/ConnectivityCallListenerService;->mCallUidMap:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 134
    .local v2, "uid":Ljava/lang/Integer;
    if-nez v2, :cond_38

    .line 135
    return-void

    .line 140
    :cond_38
    iget-object v3, p0, Landroid/net/ConnectivityCallListenerService;->mCallUidMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6a

    .line 141
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Processing transactional OTT onCallRemoved for call ID with uid: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    iget-object v1, p0, Landroid/net/ConnectivityCallListenerService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/net/ConnectivityManager;->onOttCallStateChanged(IZ)V

    .line 145
    :cond_6a
    return-void

    .line 128
    .end local v0    # "callId":Ljava/lang/String;
    .end local v2    # "uid":Ljava/lang/Integer;
    :cond_6b
    :goto_6b
    const-string v0, "onCallRemoved: Ignoring call with null call or details."

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    return-void
.end method

.method public whitelist onCreate()V
    .registers 5

    .line 95
    invoke-super {p0}, Landroid/telecom/InCallService;->onCreate()V

    .line 96
    sget-boolean v0, Landroid/net/ConnectivityCallListenerService;->DBG:Z

    const-string v1, "ConnCallListenerSvc"

    if-eqz v0, :cond_e

    const-string v0, "onCreate() called"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    :cond_e
    invoke-virtual {p0}, Landroid/net/ConnectivityCallListenerService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Landroid/net/ConnectivityCallListenerService;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 98
    const-class v0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v0}, Landroid/net/ConnectivityCallListenerService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Landroid/net/ConnectivityCallListenerService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 99
    const-class v0, Landroid/telecom/TelecomManager;

    invoke-virtual {p0, v0}, Landroid/net/ConnectivityCallListenerService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    iput-object v0, p0, Landroid/net/ConnectivityCallListenerService;->mTelecomManager:Landroid/telecom/TelecomManager;

    .line 100
    iget-object v0, p0, Landroid/net/ConnectivityCallListenerService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    const-wide/16 v2, 0x4

    invoke-virtual {v0, v2, v3}, Landroid/net/ConnectivityManager;->isFeatureEnabled(J)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/ConnectivityCallListenerService;->mSupportOttNetworkSlicing:Z

    .line 102
    sget-boolean v0, Landroid/net/ConnectivityCallListenerService;->DBG:Z

    if-eqz v0, :cond_4e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ott network slicing status:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Landroid/net/ConnectivityCallListenerService;->mSupportOttNetworkSlicing:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    :cond_4e
    return-void
.end method

.method public whitelist onDestroy()V
    .registers 3

    .line 254
    invoke-super {p0}, Landroid/telecom/InCallService;->onDestroy()V

    .line 255
    sget-boolean v0, Landroid/net/ConnectivityCallListenerService;->DBG:Z

    if-eqz v0, :cond_e

    const-string v0, "ConnCallListenerSvc"

    const-string v1, "onDestroy() called"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    :cond_e
    return-void
.end method
