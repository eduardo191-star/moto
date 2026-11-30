.class public Lcom/android/server/wifi/usd/UsdServiceImpl;
.super Landroid/net/wifi/usd/IUsdManager$Stub;
.source "UsdServiceImpl.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mUsdNativeManager:Lcom/android/server/wifi/usd/UsdNativeManager;

.field private mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

.field private mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$JRiJL9Qb0I-QYGkJqCfSCm2J0DU(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/usd/PublishConfig;Landroid/net/wifi/usd/IPublishSessionCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdServiceImpl;->lambda$publish$4(Landroid/net/wifi/usd/PublishConfig;Landroid/net/wifi/usd/IPublishSessionCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$P_arpjaRNHqSRBfXI0uYcDd8YbU(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdServiceImpl;->lambda$subscribe$5(Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SxdHJIDgA-_EC0O3BHA3J4JcxA0(Lcom/android/server/wifi/usd/UsdServiceImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/usd/UsdServiceImpl;->lambda$cancelSubscribe$1(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$bJ9U3PPdVed6CJ5S9sEPANHwzD0(Lcom/android/server/wifi/usd/UsdServiceImpl;I[B)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdServiceImpl;->lambda$updatePublish$3(I[B)V

    return-void
.end method

.method public static synthetic $r8$lambda$cJOflm25QjnDMKR3JAbZZbxDTfk(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/IBooleanListener;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/usd/UsdServiceImpl;->lambda$registerSubscriberStatusListener$8(Landroid/net/wifi/IBooleanListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dRzA8_NKyF4GeKV69yjgjOGCwWU(Lcom/android/server/wifi/usd/UsdServiceImpl;II[BLandroid/net/wifi/IBooleanListener;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/usd/UsdServiceImpl;->lambda$sendMessage$0(II[BLandroid/net/wifi/IBooleanListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gKqsFIoWQoFIj7bAM7QQug_f-KE(Lcom/android/server/wifi/usd/UsdServiceImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/usd/UsdServiceImpl;->lambda$cancelPublish$2(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$jczB_eds-55GPRiJnxnG50RjRvM(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/IBooleanListener;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/usd/UsdServiceImpl;->lambda$registerPublisherStatusListener$6(Landroid/net/wifi/IBooleanListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$u83zvA0UvLW-ezhx_acXek7Pkbg(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/IBooleanListener;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/usd/UsdServiceImpl;->lambda$unregisterSubscriberStatusListener$9(Landroid/net/wifi/IBooleanListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ztEfR8g30hFmPNae4y-089bjYtM(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/IBooleanListener;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/usd/UsdServiceImpl;->lambda$unregisterPublisherStatusListener$7(Landroid/net/wifi/IBooleanListener;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 48
    const-class v0, Lcom/android/server/wifi/usd/UsdServiceImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/usd/UsdServiceImpl;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 59
    invoke-direct {p0}, Landroid/net/wifi/usd/IUsdManager$Stub;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mContext:Landroid/content/Context;

    return-void
.end method

.method private synthetic lambda$cancelPublish$2(I)V
    .registers 2

    .line 145
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->cancelPublish(I)V

    return-void
.end method

.method private synthetic lambda$cancelSubscribe$1(I)V
    .registers 2

    .line 133
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->cancelSubscribe(I)V

    return-void
.end method

.method private synthetic lambda$publish$4(Landroid/net/wifi/usd/PublishConfig;Landroid/net/wifi/usd/IPublishSessionCallback;)V
    .registers 3

    .line 174
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdRequestManager;->publish(Landroid/net/wifi/usd/PublishConfig;Landroid/net/wifi/usd/IPublishSessionCallback;)V

    return-void
.end method

.method private synthetic lambda$registerPublisherStatusListener$6(Landroid/net/wifi/IBooleanListener;)V
    .registers 2

    .line 201
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->registerPublisherStatusListener(Landroid/net/wifi/IBooleanListener;)V

    return-void
.end method

.method private synthetic lambda$registerSubscriberStatusListener$8(Landroid/net/wifi/IBooleanListener;)V
    .registers 2

    .line 224
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->registerSubscriberStatusListener(Landroid/net/wifi/IBooleanListener;)V

    return-void
.end method

.method private synthetic lambda$sendMessage$0(II[BLandroid/net/wifi/IBooleanListener;)V
    .registers 5

    .line 120
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/usd/UsdRequestManager;->sendMessage(II[BLandroid/net/wifi/IBooleanListener;)V

    return-void
.end method

.method private synthetic lambda$subscribe$5(Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V
    .registers 3

    .line 190
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdRequestManager;->subscribe(Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V

    return-void
.end method

.method private synthetic lambda$unregisterPublisherStatusListener$7(Landroid/net/wifi/IBooleanListener;)V
    .registers 2

    .line 213
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->unregisterPublisherStatusListener(Landroid/net/wifi/IBooleanListener;)V

    return-void
.end method

.method private synthetic lambda$unregisterSubscriberStatusListener$9(Landroid/net/wifi/IBooleanListener;)V
    .registers 2

    .line 236
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->unregisterSubscriberStatusListener(Landroid/net/wifi/IBooleanListener;)V

    return-void
.end method

.method private synthetic lambda$updatePublish$3(I[B)V
    .registers 3

    .line 158
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdRequestManager;->updatePublish(I[B)V

    return-void
.end method


# virtual methods
.method public cancelPublish(I)V
    .registers 5

    .line 140
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 141
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 144
    sget-object v0, Lcom/android/server/wifi/usd/UsdServiceImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cancelPublish: ( sessionId = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " )"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/usd/UsdServiceImpl;I)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 142
    :cond_2f
    const-string p0, "App not allowed to use USD (uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public cancelSubscribe(I)V
    .registers 5

    .line 128
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 129
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 132
    sget-object v0, Lcom/android/server/wifi/usd/UsdServiceImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cancelSubscribe: ( sessionId = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " )"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/usd/UsdServiceImpl;I)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 130
    :cond_2f
    const-string p0, "App not allowed to use USD (uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public getCharacteristics()Landroid/net/wifi/usd/Characteristics;
    .registers 3

    .line 100
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 101
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 104
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getCharacteristics()Landroid/net/wifi/usd/Characteristics;

    move-result-object p0

    return-object p0

    .line 102
    :cond_13
    const-string p0, "App not allowed to use USD (uid = "

    const-string v1, ")"

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getMockableCallingUid()I
    .registers 1

    .line 92
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    return p0
.end method

.method public publish(Landroid/net/wifi/usd/PublishConfig;Landroid/net/wifi/usd/IPublishSessionCallback;)V
    .registers 6

    .line 166
    const-string v0, "publishConfig must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 167
    const-string v0, "callback must not be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 168
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 169
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 173
    sget-object v0, Lcom/android/server/wifi/usd/UsdServiceImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "publish "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/usd/PublishConfig;Landroid/net/wifi/usd/IPublishSessionCallback;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 170
    :cond_34
    const-string p0, "App not allowed to use USD (uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public registerPublisherStatusListener(Landroid/net/wifi/IBooleanListener;)V
    .registers 4

    .line 197
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 198
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 201
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/IBooleanListener;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 199
    :cond_17
    const-string p0, "App not allowed to use USD (uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public registerSubscriberStatusListener(Landroid/net/wifi/IBooleanListener;)V
    .registers 4

    .line 220
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 221
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 224
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/IBooleanListener;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 222
    :cond_17
    const-string p0, "App not allowed to use USD (uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public sendMessage(II[BLandroid/net/wifi/IBooleanListener;)V
    .registers 12

    .line 112
    const-string v0, "message must not be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 113
    const-string v0, "listener must not be null"

    invoke-static {p4, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 114
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 115
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_47

    .line 118
    sget-object v0, Lcom/android/server/wifi/usd/UsdServiceImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sendMessage ( peerId = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " , message length = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, p3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " )"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda8;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/usd/UsdServiceImpl;II[BLandroid/net/wifi/IBooleanListener;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 116
    :cond_47
    const-string p0, "App not allowed to use USD (uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public start(Lcom/android/server/wifi/WifiInjector;)V
    .registers 9

    .line 67
    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 68
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiPermissionsUtil()Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 69
    new-instance p1, Lcom/android/server/wifi/usd/UsdNativeManager;

    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiNative()Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/android/server/wifi/usd/UsdNativeManager;-><init>(Lcom/android/server/wifi/WifiNative;)V

    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdNativeManager:Lcom/android/server/wifi/usd/UsdNativeManager;

    .line 70
    new-instance v1, Lcom/android/server/wifi/usd/UsdRequestManager;

    iget-object v2, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdNativeManager:Lcom/android/server/wifi/usd/UsdNativeManager;

    iget-object p1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 71
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiThreadRunner()Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v3

    iget-object p1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 72
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v4

    iget-object p1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 73
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getClock()Lcom/android/server/wifi/Clock;

    move-result-object v5

    iget-object p1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getAlarmManager()Landroid/app/AlarmManager;

    move-result-object v6

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/usd/UsdRequestManager;-><init>(Lcom/android/server/wifi/usd/UsdNativeManager;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/Clock;Landroid/app/AlarmManager;)V

    iput-object v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

    .line 74
    iget-object p1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiThreadRunner()Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 75
    sget-object p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->TAG:Ljava/lang/String;

    const-string p1, "start"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public startLate()V
    .registers 3

    .line 82
    sget-object v0, Lcom/android/server/wifi/usd/UsdServiceImpl;->TAG:Ljava/lang/String;

    const-string v1, "startLate"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mUsdRequestManager:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getCharacteristics()Landroid/net/wifi/usd/Characteristics;

    return-void
.end method

.method public subscribe(Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V
    .registers 6

    .line 182
    const-string v0, "subscribeConfig must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 183
    const-string v0, "callback must not be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 184
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 185
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 189
    sget-object v0, Lcom/android/server/wifi/usd/UsdServiceImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "subscribe "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 186
    :cond_34
    const-string p0, "App not allowed to use USD (uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public unregisterPublisherStatusListener(Landroid/net/wifi/IBooleanListener;)V
    .registers 4

    .line 208
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 209
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 212
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/IBooleanListener;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 210
    :cond_17
    const-string p0, "App not allowed to use USD (uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public unregisterSubscriberStatusListener(Landroid/net/wifi/IBooleanListener;)V
    .registers 4

    .line 231
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 232
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 235
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/IBooleanListener;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 233
    :cond_17
    const-string p0, "App not allowed to use USD (uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public updatePublish(I[B)V
    .registers 6

    .line 152
    const-string v0, "Service specific info must not be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 153
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 154
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 157
    sget-object v0, Lcom/android/server/wifi/usd/UsdServiceImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updatePublish: ( sessionId = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " )"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/usd/UsdServiceImpl;I[B)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 155
    :cond_34
    const-string p0, "App not allowed to use USD (uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method
