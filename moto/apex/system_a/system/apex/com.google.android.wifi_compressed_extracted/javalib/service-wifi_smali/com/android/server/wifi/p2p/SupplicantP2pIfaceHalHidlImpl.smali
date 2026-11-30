.class public Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;
.super Ljava/lang/Object;
.source "SupplicantP2pIfaceHalHidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;


# static fields
.field public static final HAL_INSTANCE_NAME:Ljava/lang/String; = "default"

.field private static final WPS_DEVICE_TYPE_PATTERN:Ljava/util/regex/Pattern;

.field private static sHalVerboseLoggingEnabled:Z = true

.field private static sVerboseLoggingEnabled:Z = true


# instance fields
.field private mCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;

.field private mHidlSupplicantIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;

.field private mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

.field private mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

.field private mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

.field private final mLock:Ljava/lang/Object;

.field private final mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

.field private final mServiceManagerDeathRecipient:Landroid/os/IHwBinder$DeathRecipient;

.field private final mServiceNotificationCallback:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;

.field private final mSupplicantDeathRecipient:Landroid/os/IHwBinder$DeathRecipient;


# direct methods
.method public static synthetic $r8$lambda$07MqRSm5q8w9DGEnah5xTT_zMx8(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)V
    .registers 4

    .line 384
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-eqz v0, :cond_1a

    .line 385
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Failed to get ISupplicantIface "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 388
    :cond_1a
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2csc_DNbvpP0m4FTNrJZZUA62Wc(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;J)V
    .registers 5

    .line 1805
    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p2, p3}, Ljava/lang/Long;-><init>(J)V

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$3_IdBn1oMIPLYl_vU3AS8hv2pTM(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 3

    .line 1994
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8IClSVy_Du4S_gpCjqLWY2OCuhk(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->lambda$new$0(J)V

    return-void
.end method

.method public static synthetic $r8$lambda$Avs0sfUKc7ClwjiFa-lnSCrA-jI(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->lambda$new$1(J)V

    return-void
.end method

.method public static synthetic $r8$lambda$CX_HsMr9gHSrqDz27qMVM5GLvEs(Ljava/util/ArrayList;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 4

    .line 362
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-eqz v0, :cond_1a

    .line 363
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Getting Supplicant Interfaces failed: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 366
    :cond_1a
    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$EXx2l-KMsbTyvhoGcMG22pYsVAM(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;[B)V
    .registers 3

    .line 2231
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NMizRNHnQAFITVHgOrMsi7RgVm0(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 3

    .line 1472
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Q3WBF1MyDgUzj_eahqstKqu2keg(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;[B)V
    .registers 5

    .line 1233
    :try_start_0
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    goto :goto_e

    :catch_5
    move-exception p2

    .line 1235
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    const-string v1, "Could not process reported address."

    invoke-static {v0, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p2, 0x0

    .line 1237
    :goto_e
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UWvp-HpWO00dwXp34Fx-M3zxvp8(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 3

    .line 2129
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UYetFLHc1HIOUD68sqbXY0HQ_co(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Z)V
    .registers 3

    .line 2249
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$W89OPE77CFCZ0BbeV8PDqSrMpRs(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 3

    .line 2214
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$d-bbMM7g24-k-em9fS2h-Q38vDQ(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 5

    if-eqz p2, :cond_13

    .line 1282
    :try_start_2
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->encodeSsid(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p2

    .line 1281
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->removeEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_a} :catch_b

    goto :goto_14

    :catch_b
    move-exception p2

    .line 1284
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    const-string v1, "Could not encode SSID."

    invoke-static {v0, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_13
    const/4 p2, 0x0

    .line 1287
    :goto_14
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$eqxJaWxub4Z_OVZklO2yznRBaTc(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Z)V
    .registers 3

    .line 2192
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$i0Y7w7CFPf-3vmNHE7QvTjo_mmE(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 3

    .line 2395
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jSkuqEgbYnY5wF-9NnuIrL3NSKM(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)V
    .registers 5

    .line 417
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-eqz v0, :cond_1d

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1d

    .line 419
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Failed to get ISupplicantIface "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 422
    :cond_1d
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jtdQv5XcI8dxMKAtKbdr7h7lml0(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 3

    .line 1023
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$r2KFehrJj4kWaYtTHanQRv8G8Y8(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantNetwork;)V
    .registers 3

    .line 2154
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$u_Xkckg99_H7a46FMaS0-eKGr3w(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 3

    .line 2367
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yn_vXtZ7SzxaDmahi1p-kyAE5TU(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 3

    .line 2519
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMonitor(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;)Lcom/android/server/wifi/p2p/WifiP2pMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minitSupplicantService(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->initSupplicantService()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msupplicantServiceDiedHandler(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsVerboseLoggingEnabled()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->sVerboseLoggingEnabled:Z

    return v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 83
    const-string v0, "^(\\d{1,2})-([0-9a-fA-F]{8})-(\\d{1,2})$"

    .line 84
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->WPS_DEVICE_TYPE_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pMonitor;)V
    .registers 4

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 89
    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    .line 90
    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    .line 91
    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mHidlSupplicantIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;

    .line 92
    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    .line 93
    new-instance v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$1;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;)V

    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mServiceNotificationCallback:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;

    .line 110
    new-instance v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;)V

    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mServiceManagerDeathRecipient:Landroid/os/IHwBinder$DeathRecipient;

    .line 118
    new-instance v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;)V

    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mSupplicantDeathRecipient:Landroid/os/IHwBinder$DeathRecipient;

    .line 127
    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;

    .line 130
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    return-void
.end method

.method private addIfaceV1_1(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;
    .registers 8

    .line 402
    const-string v0, "ISupplicant.addInterface exception: "

    const-string v1, "addInterface("

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 403
    :try_start_7
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;-><init>()V

    .line 404
    iput-object p1, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;->name:Ljava/lang/String;

    const/4 p1, 0x1

    .line 405
    iput p1, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;->type:I

    .line 406
    new-instance p1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_27
    .catchall {:try_start_7 .. :try_end_27} :catchall_37

    const/4 v1, 0x0

    .line 410
    :try_start_28
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getSupplicantMockableV1_1()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;

    move-result-object v4

    if-nez v4, :cond_3b

    .line 412
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v3, "Can\'t call addIface: ISupplicantP2pIface is null"

    invoke-static {p1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_35} :catch_39
    .catchall {:try_start_28 .. :try_end_35} :catchall_37

    .line 413
    :try_start_35
    monitor-exit v2
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_37

    return-object v1

    :catchall_37
    move-exception p0

    goto :goto_61

    :catch_39
    move-exception p1

    goto :goto_4b

    .line 415
    :cond_3b
    :try_start_3b
    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda14;

    invoke-direct {v5, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {v4, v3, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;->addInterface(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant$addInterfaceCallback;)V
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_3b .. :try_end_43} :catch_39
    .catchall {:try_start_3b .. :try_end_43} :catchall_37

    .line 429
    :try_start_43
    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;

    monitor-exit v2

    return-object p0

    .line 425
    :goto_4b
    const-string v3, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 427
    monitor-exit v2

    return-object v1

    .line 430
    :goto_61
    monitor-exit v2
    :try_end_62
    .catchall {:try_start_43 .. :try_end_62} :catchall_37

    throw p0
.end method

.method private checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z
    .registers 3

    .line 615
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    if-nez p0, :cond_1e

    .line 616
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Can\'t call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": ISupplicantP2pIface is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method public static enableVerboseLogging(ZZ)V
    .registers 2

    .line 154
    sput-boolean p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->sVerboseLoggingEnabled:Z

    .line 155
    sput-boolean p1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->sHalVerboseLoggingEnabled:Z

    .line 156
    invoke-static {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->enableVerboseLogging(ZZ)V

    .line 157
    invoke-static {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;->enableVerboseLogging(ZZ)V

    return-void
.end method

.method private getIfaceV1_0(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;
    .registers 11

    .line 353
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    const/4 v1, 0x0

    const-string v2, "SupplicantP2pIfaceHalHidlImpl"

    if-nez v0, :cond_d

    .line 354
    const-string p0, "Can\'t call getIface: ISupplicant is null"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 358
    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 360
    :try_start_12
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    new-instance v4, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda16;

    invoke-direct {v4, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda16;-><init>(Ljava/util/ArrayList;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;->listInterfaces(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$listInterfacesCallback;)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_1c} :catch_76

    .line 372
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_2b

    .line 373
    const-string p1, "Got zero HIDL supplicant ifaces. Stopping supplicant HIDL startup."

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    return-object v1

    .line 377
    :cond_2b
    new-instance v3, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    const-string v4, "getInterface()"

    invoke-direct {v3, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V

    .line 379
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :cond_37
    if-ge v5, v4, :cond_6f

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;

    .line 380
    iget v7, v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;->type:I

    const/4 v8, 0x1

    if-ne v7, v8, :cond_37

    iget-object v7, v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;->name:Ljava/lang/String;

    invoke-virtual {p1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_37

    .line 382
    :try_start_4e
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    new-instance v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda17;

    invoke-direct {v0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {p1, v6, v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;->getInterface(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$getInterfaceCallback;)V
    :try_end_58
    .catch Landroid/os/RemoteException; {:try_start_4e .. :try_end_58} :catch_59
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4e .. :try_end_58} :catch_59

    goto :goto_6f

    :catch_59
    move-exception p1

    .line 391
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "ISupplicant.getInterface exception: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    return-object v1

    .line 398
    :cond_6f
    :goto_6f
    invoke-virtual {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;

    return-object p0

    :catch_76
    move-exception p0

    .line 369
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "ISupplicant.listInterfaces exception: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private getNetwork(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;
    .registers 8

    .line 2146
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "getNetwork("

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2147
    :try_start_7
    const-string v3, "getNetwork"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_14

    monitor-exit v2

    return-object v4

    :catchall_12
    move-exception p0

    goto :goto_65

    .line 2148
    :cond_14
    new-instance v3, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_7 .. :try_end_2a} :catchall_12

    .line 2151
    :try_start_2a
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda6;

    invoke-direct {v5, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {v1, p1, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->getNetwork(ILcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface$getNetworkCallback;)V
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_34} :catch_35
    .catchall {:try_start_2a .. :try_end_34} :catchall_12

    goto :goto_4a

    :catch_35
    move-exception p1

    .line 2157
    :try_start_36
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2158
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2160
    :goto_4a
    invoke-virtual {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_59

    .line 2161
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "getNetwork got null network"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2162
    monitor-exit v2

    return-object v4

    .line 2164
    :cond_59
    invoke-virtual {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantNetwork;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getP2pNetworkMockable(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantNetwork;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;

    move-result-object p0

    monitor-exit v2

    return-object p0

    .line 2165
    :goto_65
    monitor-exit v2
    :try_end_66
    .catchall {:try_start_36 .. :try_end_66} :catchall_12

    throw p0
.end method

.method private getSupplicantP2pIfaceAndLogFailureV1_2(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantP2pIface;
    .registers 5

    .line 628
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 630
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getP2pIfaceMockableV1_2()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantP2pIface;

    move-result-object p0

    if-nez p0, :cond_26

    .line 632
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": ISupplicantP2pIface is null"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 633
    monitor-exit v1

    return-object p0

    :catchall_24
    move-exception p0

    goto :goto_28

    .line 635
    :cond_26
    monitor-exit v1

    return-object p0

    .line 636
    :goto_28
    monitor-exit v1
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_24

    throw p0
.end method

.method private getSupplicantP2pIfaceAndLogFailureV1_4(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIface;
    .registers 5

    .line 645
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 647
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getP2pIfaceMockableV1_4()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIface;

    move-result-object p0

    if-nez p0, :cond_26

    .line 649
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": ISupplicantP2pIface is null"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 650
    monitor-exit v1

    return-object p0

    :catchall_24
    move-exception p0

    goto :goto_28

    .line 652
    :cond_26
    monitor-exit v1

    return-object p0

    .line 653
    :goto_28
    monitor-exit v1
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_24

    throw p0
.end method

.method private initSupplicantService()Z
    .registers 6

    .line 263
    const-string v0, "ISupplicant.getService exception: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 265
    :try_start_6
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getSupplicantMockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_c} :catch_24
    .catchall {:try_start_6 .. :try_end_c} :catchall_17

    if-nez v3, :cond_19

    .line 271
    :try_start_e
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string v0, "Got null ISupplicant service. Stopping supplicant HIDL startup"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    monitor-exit v1

    return v2

    :catchall_17
    move-exception p0

    goto :goto_38

    .line 274
    :cond_19
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->linkToSupplicantDeath()Z

    move-result p0

    if-nez p0, :cond_21

    .line 275
    monitor-exit v1

    return v2

    .line 277
    :cond_21
    monitor-exit v1

    const/4 p0, 0x1

    return p0

    :catch_24
    move-exception p0

    .line 267
    const-string v3, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    monitor-exit v1

    return v2

    .line 277
    :goto_38
    monitor-exit v1
    :try_end_39
    .catchall {:try_start_e .. :try_end_39} :catchall_17

    throw p0
.end method

.method private isV1_1()Z
    .registers 7

    .line 583
    const-string v0, "ISupplicant.getService exception: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 585
    :try_start_6
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getSupplicantMockableV1_1()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;

    move-result-object p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_a} :catch_11
    .catchall {:try_start_6 .. :try_end_a} :catchall_f

    if-eqz p0, :cond_d

    const/4 v2, 0x1

    :cond_d
    :try_start_d
    monitor-exit v1

    return v2

    :catchall_f
    move-exception p0

    goto :goto_28

    :catch_11
    move-exception v3

    .line 587
    const-string v4, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 589
    monitor-exit v1

    return v2

    .line 591
    :goto_28
    monitor-exit v1
    :try_end_29
    .catchall {:try_start_d .. :try_end_29} :catchall_f

    throw p0
.end method

.method private synthetic lambda$new$0(J)V
    .registers 6

    .line 112
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IServiceManager died: cookie="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 114
    :try_start_16
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    const/4 p2, 0x0

    .line 115
    iput-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    .line 116
    monitor-exit p1

    return-void

    :catchall_1e
    move-exception p0

    monitor-exit p1
    :try_end_20
    .catchall {:try_start_16 .. :try_end_20} :catchall_1e

    throw p0
.end method

.method private synthetic lambda$new$1(J)V
    .registers 6

    .line 120
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ISupplicant/ISupplicantP2pIface died: cookie="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 122
    :try_start_16
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 123
    monitor-exit p1

    return-void

    :catchall_1b
    move-exception p0

    monitor-exit p1
    :try_end_1d
    .catchall {:try_start_16 .. :try_end_1d} :catchall_1b

    throw p0
.end method

.method private linkToServiceManagerDeath()Z
    .registers 7

    .line 134
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    const/4 v2, 0x0

    if-nez v1, :cond_8

    return v2

    .line 136
    :cond_8
    :try_start_8
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mServiceManagerDeathRecipient:Landroid/os/IHwBinder$DeathRecipient;

    const-wide/16 v4, 0x0

    invoke-interface {v1, v3, v4, v5}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result v1

    if-nez v1, :cond_20

    .line 137
    const-string v1, "Error on linkToDeath on IServiceManager"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    const/4 v1, 0x0

    .line 139
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_1d} :catch_1e

    return v2

    :catch_1e
    move-exception p0

    goto :goto_22

    :cond_20
    const/4 p0, 0x1

    return p0

    .line 143
    :goto_22
    const-string v1, "IServiceManager.linkToDeath exception"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2
.end method

.method private linkToSupplicantDeath()Z
    .registers 7

    .line 248
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    const/4 v2, 0x0

    if-nez v1, :cond_8

    return v2

    .line 250
    :cond_8
    :try_start_8
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mSupplicantDeathRecipient:Landroid/os/IHwBinder$DeathRecipient;

    const-wide/16 v4, 0x0

    invoke-interface {v1, v3, v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result v1

    if-nez v1, :cond_1d

    .line 251
    const-string v1, "Error on linkToDeath on ISupplicant"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_1a} :catch_1b

    return v2

    :catch_1b
    move-exception p0

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x1

    return p0

    .line 256
    :goto_1f
    const-string v1, "ISupplicant.linkToDeath exception"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2
.end method

.method private linkToSupplicantP2pIfaceDeath()Z
    .registers 7

    .line 282
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    const/4 v2, 0x0

    if-nez v1, :cond_8

    return v2

    .line 284
    :cond_8
    :try_start_8
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mSupplicantDeathRecipient:Landroid/os/IHwBinder$DeathRecipient;

    const-wide/16 v4, 0x0

    invoke-interface {v1, v3, v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result v1

    if-nez v1, :cond_1d

    .line 285
    const-string v1, "Error on linkToDeath on ISupplicantP2pIface"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_1a} :catch_1b

    return v2

    :catch_1b
    move-exception p0

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x1

    return p0

    .line 290
    :goto_1f
    const-string v1, "ISupplicantP2pIface.linkToDeath exception"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2
.end method

.method private listNetworks()Ljava/util/List;
    .registers 7

    .line 2123
    const-string v0, "ISupplicantP2pIface exception: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2124
    :try_start_5
    const-string v2, "listNetworks"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_12

    const/4 p0, 0x0

    monitor-exit v1

    return-object p0

    :catchall_10
    move-exception p0

    goto :goto_41

    .line 2125
    :cond_12
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    const-string v3, "listNetworks()"

    invoke-direct {v2, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_10

    .line 2127
    :try_start_19
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    new-instance v4, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda18;

    invoke-direct {v4, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->listNetworks(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface$listNetworksCallback;)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_23} :catch_24
    .catchall {:try_start_19 .. :try_end_23} :catchall_10

    goto :goto_39

    :catch_24
    move-exception v3

    .line 2132
    :try_start_25
    const-string v4, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2133
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2135
    :goto_39
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    monitor-exit v1

    return-object p0

    .line 2136
    :goto_41
    monitor-exit v1
    :try_end_42
    .catchall {:try_start_25 .. :try_end_42} :catchall_10

    throw p0
.end method

.method protected static logCompletion(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    if-nez p1, :cond_17

    .line 604
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " completed successfully."

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->logd(Ljava/lang/String;)V

    return-void

    .line 606
    :cond_17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " failed: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " ("

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected static logd(Ljava/lang/String;)V
    .registers 3

    .line 595
    sget-boolean v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->sVerboseLoggingEnabled:Z

    if-eqz v0, :cond_a

    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a
    return-void
.end method

.method protected static logw(Ljava/lang/String;)V
    .registers 3

    .line 599
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private removeIfaceV1_1(Ljava/lang/String;)Z
    .registers 8

    .line 456
    const-string v0, "ISupplicant.removeInterface exception: "

    const-string v1, "Failed to remove iface "

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    const/4 v3, 0x0

    .line 459
    :try_start_8
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getSupplicantMockableV1_1()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;

    move-result-object v4

    if-nez v4, :cond_1b

    .line 461
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v1, "Can\'t call removeIface: ISupplicantP2pIface is null"

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_15} :catch_19
    .catchall {:try_start_8 .. :try_end_15} :catchall_17

    .line 462
    :try_start_15
    monitor-exit v2
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_17

    return v3

    :catchall_17
    move-exception p0

    goto :goto_5f

    :catch_19
    move-exception p1

    goto :goto_49

    .line 464
    :cond_1b
    :try_start_1b
    new-instance v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;

    invoke-direct {v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;-><init>()V

    .line 465
    iput-object p1, v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;->name:Ljava/lang/String;

    const/4 p1, 0x1

    .line 466
    iput p1, v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;->type:I

    .line 467
    invoke-interface {v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;->removeInterface(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v4

    .line 468
    iget v5, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-eqz v5, :cond_42

    .line 469
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_40} :catch_19
    .catchall {:try_start_1b .. :try_end_40} :catchall_17

    .line 470
    :try_start_40
    monitor-exit v2
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_17

    return v3

    :cond_42
    const/4 v1, 0x0

    .line 472
    :try_start_43
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;
    :try_end_45
    .catch Landroid/os/RemoteException; {:try_start_43 .. :try_end_45} :catch_19
    .catchall {:try_start_43 .. :try_end_45} :catchall_17

    .line 478
    :try_start_45
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    .line 479
    monitor-exit v2

    return p1

    .line 474
    :goto_49
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 476
    monitor-exit v2

    return v3

    .line 480
    :goto_5f
    monitor-exit v2
    :try_end_60
    .catchall {:try_start_45 .. :try_end_60} :catchall_17

    throw p0
.end method

.method public static serviceDeclared()Z
    .registers 4

    const/4 v0, 0x0

    .line 514
    :try_start_1
    invoke-static {}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getService()Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    move-result-object v1

    .line 515
    const-string v2, "android.hardware.wifi.supplicant@1.0::ISupplicant"

    .line 516
    const-string v3, "default"

    invoke-interface {v1, v2, v3}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getTransport(Ljava/lang/String;Ljava/lang/String;)B

    move-result v1
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_d} :catch_11

    if-eqz v1, :cond_10

    const/4 v0, 0x1

    :cond_10
    return v0

    .line 522
    :catch_11
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v2, "Unable to check for existence of HIDL service."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private setDebugParams(IZZ)Z
    .registers 9

    .line 179
    const-string v0, "Exception while setting debug params for ISupplicant service: "

    const-string v1, "Failed to set debug params "

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 180
    :try_start_7
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    const/4 v4, 0x0

    if-nez v3, :cond_17

    .line 181
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Got null ISupplicant service. Stopping supplicant HIDL startup"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    monitor-exit v2
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_15

    return v4

    :catchall_15
    move-exception p0

    goto :goto_50

    .line 186
    :cond_17
    :try_start_17
    invoke-interface {v3, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;->setDebugParams(IZZ)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    if-eqz p1, :cond_27

    .line 187
    iget p2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_1f} :catch_25
    .catchall {:try_start_17 .. :try_end_1f} :catchall_15

    if-eqz p2, :cond_22

    goto :goto_27

    .line 196
    :cond_22
    :try_start_22
    monitor-exit v2
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_15

    const/4 p0, 0x1

    return p0

    :catch_25
    move-exception p1

    goto :goto_3a

    .line 188
    :cond_27
    :goto_27
    :try_start_27
    const-string p2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_38} :catch_25
    .catchall {:try_start_27 .. :try_end_38} :catchall_15

    .line 189
    :try_start_38
    monitor-exit v2

    return v4

    .line 192
    :goto_3a
    const-string p2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 194
    monitor-exit v2

    return v4

    .line 196
    :goto_50
    monitor-exit v2
    :try_end_51
    .catchall {:try_start_38 .. :try_end_51} :catchall_15

    throw p0
.end method

.method private static stringToWpsConfigMethod(Ljava/lang/String;)S
    .registers 8

    .line 2749
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x4

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    sparse-switch v0, :sswitch_data_ec

    goto/16 :goto_bd

    :sswitch_13
    const-string v0, "int_nfc_token"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto/16 :goto_bd

    :cond_1d
    const/16 v6, 0xd

    goto/16 :goto_bd

    :sswitch_21
    const-string v0, "display"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    goto/16 :goto_bd

    :cond_2b
    const/16 v6, 0xc

    goto/16 :goto_bd

    :sswitch_2f
    const-string v0, "physical_push_button"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    goto/16 :goto_bd

    :cond_39
    const/16 v6, 0xb

    goto/16 :goto_bd

    :sswitch_3d
    const-string v0, "ext_nfc_token"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    goto/16 :goto_bd

    :cond_47
    const/16 v6, 0xa

    goto/16 :goto_bd

    :sswitch_4b
    const-string v0, "label"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_55

    goto/16 :goto_bd

    :cond_55
    const/16 v6, 0x9

    goto/16 :goto_bd

    :sswitch_59
    const-string v0, "usba"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    goto/16 :goto_bd

    :cond_63
    move v6, v1

    goto/16 :goto_bd

    :sswitch_66
    const-string v0, "p2ps"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6f

    goto :goto_bd

    :cond_6f
    const/4 v6, 0x7

    goto :goto_bd

    :sswitch_71
    const-string v0, "push_button"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7a

    goto :goto_bd

    :cond_7a
    const/4 v6, 0x6

    goto :goto_bd

    :sswitch_7c
    const-string v0, "nfc_interface"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_85

    goto :goto_bd

    :cond_85
    const/4 v6, 0x5

    goto :goto_bd

    :sswitch_87
    const-string v0, "physical_display"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_90

    goto :goto_bd

    :cond_90
    move v6, v2

    goto :goto_bd

    :sswitch_92
    const-string v0, "virtual_display"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9b

    goto :goto_bd

    :cond_9b
    const/4 v6, 0x3

    goto :goto_bd

    :sswitch_9d
    const-string v0, "keypad"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a6

    goto :goto_bd

    :cond_a6
    move v6, v3

    goto :goto_bd

    :sswitch_a8
    const-string v0, "ethernet"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b1

    goto :goto_bd

    :cond_b1
    move v6, v4

    goto :goto_bd

    :sswitch_b3
    const-string v0, "virtual_push_button"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bc

    goto :goto_bd

    :cond_bc
    move v6, v5

    :goto_bd
    packed-switch v6, :pswitch_data_126

    .line 2779
    const-string v0, "Invalid WPS config method: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return v5

    :pswitch_ca
    const/16 p0, 0x20

    return p0

    :pswitch_cd
    return v1

    :pswitch_ce
    const/16 p0, 0x480

    return p0

    :pswitch_d1
    const/16 p0, 0x10

    return p0

    :pswitch_d4
    return v2

    :pswitch_d5
    return v4

    :pswitch_d6
    const/16 p0, 0x1000

    return p0

    :pswitch_d9
    const/16 p0, 0x80

    return p0

    :pswitch_dc
    const/16 p0, 0x40

    return p0

    :pswitch_df
    const/16 p0, 0x4008

    return p0

    :pswitch_e2
    const/16 p0, 0x2008

    return p0

    :pswitch_e5
    const/16 p0, 0x100

    return p0

    :pswitch_e8
    return v3

    :pswitch_e9
    const/16 p0, 0x280

    return p0

    :sswitch_data_ec
    .sparse-switch
        -0x6a36973d -> :sswitch_b3
        -0x5499b029 -> :sswitch_a8
        -0x43a17e2c -> :sswitch_9d
        -0x24a05c72 -> :sswitch_92
        -0x1f2626a6 -> :sswitch_87
        -0x1943c85b -> :sswitch_7c
        -0x18d6dc09 -> :sswitch_71
        0x33b345 -> :sswitch_66
        0x36eb5d -> :sswitch_59
        0x61f7ef4 -> :sswitch_4b
        0xab4a9c7 -> :sswitch_3d
        0x445bd88f -> :sswitch_2f
        0x63a518c2 -> :sswitch_21
        0x77d04e15 -> :sswitch_13
    .end sparse-switch

    :pswitch_data_126
    .packed-switch 0x0
        :pswitch_e9
        :pswitch_e8
        :pswitch_e5
        :pswitch_e2
        :pswitch_df
        :pswitch_dc
        :pswitch_d9
        :pswitch_d6
        :pswitch_d5
        :pswitch_d4
        :pswitch_d1
        :pswitch_ce
        :pswitch_cd
        :pswitch_ca
    .end packed-switch
.end method

.method private supplicantServiceDiedHandler()V
    .registers 3

    .line 484
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 485
    :try_start_4
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    .line 486
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    .line 487
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_a

    throw p0
.end method

.method private wpsInfoToConfigMethod(I)I
    .registers 3

    if-eqz p1, :cond_20

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1f

    const/4 p0, 0x2

    if-eq p1, p0, :cond_1f

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1f

    .line 669
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported WPS provision method: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_1f
    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public authorizeConnectRequestOnGroupOwner(Landroid/net/wifi/p2p/WifiP2pConfig;Ljava/lang/String;)Z
    .registers 3

    .line 2741
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "authorizeConnectRequestOnGroupOwner() is not supported."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public cancelConnect()Z
    .registers 7

    .line 1045
    const-string v0, "ISupplicantP2pIface exception: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1046
    :try_start_5
    const-string v2, "cancelConnect"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_12

    const/4 p0, 0x0

    monitor-exit v1

    return p0

    :catchall_10
    move-exception p0

    goto :goto_3e

    .line 1047
    :cond_12
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    const-string v3, "cancelConnect()"

    invoke-direct {v2, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_10

    .line 1049
    :try_start_19
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->cancelConnect()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_22} :catch_23
    .catchall {:try_start_19 .. :try_end_22} :catchall_10

    goto :goto_38

    :catch_23
    move-exception v3

    .line 1051
    :try_start_24
    const-string v4, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1052
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1054
    :goto_38
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v1

    return p0

    .line 1055
    :goto_3e
    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_24 .. :try_end_3f} :catchall_10

    throw p0
.end method

.method public cancelServiceDiscovery(Ljava/lang/String;)Z
    .registers 9

    .line 1826
    const-string v0, "Service discovery identifier invalid: "

    const-string v1, "ISupplicantP2pIface exception: "

    const-string v2, "cancelServiceDiscovery("

    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1827
    :try_start_9
    const-string v4, "cancelServiceDiscovery"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_16

    monitor-exit v3

    return v5

    :catchall_14
    move-exception p0

    goto :goto_6c

    :cond_16
    if-nez p1, :cond_21

    .line 1829
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "cancelServiceDiscovery requires a valid tag."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1830
    monitor-exit v3
    :try_end_20
    .catchall {:try_start_9 .. :try_end_20} :catchall_14

    return v5

    .line 1835
    :cond_21
    :try_start_21
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4
    :try_end_25
    .catch Ljava/lang/NumberFormatException; {:try_start_21 .. :try_end_25} :catch_60
    .catchall {:try_start_21 .. :try_end_25} :catchall_14

    .line 1841
    :try_start_25
    new-instance v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_3b
    .catchall {:try_start_25 .. :try_end_3b} :catchall_14

    .line 1844
    :try_start_3b
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {p1, v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->cancelServiceDiscovery(J)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_44
    .catch Landroid/os/RemoteException; {:try_start_3b .. :try_end_44} :catch_45
    .catchall {:try_start_3b .. :try_end_44} :catchall_14

    goto :goto_5a

    :catch_45
    move-exception p1

    .line 1846
    :try_start_46
    const-string v2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1847
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1850
    :goto_5a
    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v3

    return p0

    :catch_60
    move-exception p0

    .line 1837
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1838
    monitor-exit v3

    return v5

    .line 1851
    :goto_6c
    monitor-exit v3
    :try_end_6d
    .catchall {:try_start_46 .. :try_end_6d} :catchall_14

    throw p0
.end method

.method public configureEapolIpAddressAllocationParams(IIII)Z
    .registers 5

    .line 2655
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "configureEapolIpAddressAllocationParams() is not supported."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public configureExtListen(ZIILandroid/net/wifi/p2p/WifiP2pExtListenParams;)Z
    .registers 10

    .line 1496
    const-string p4, "Invalid parameters supplied to configureExtListen: "

    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "configureExtListen("

    const/4 v2, 0x0

    if-eqz p1, :cond_c

    if-ge p3, p2, :cond_c

    return v2

    .line 1499
    :cond_c
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1500
    :try_start_f
    const-string v4, "configureExtListen"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1b

    monitor-exit v3

    return v2

    :catchall_19
    move-exception p0

    goto :goto_82

    :cond_1b
    if-nez p1, :cond_1f

    move p2, v2

    move p3, p2

    :cond_1f
    if-ltz p2, :cond_67

    if-gez p3, :cond_24

    goto :goto_67

    .line 1516
    :cond_24
    new-instance p1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p1, p4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_42
    .catchall {:try_start_f .. :try_end_42} :catchall_19

    .line 1519
    :try_start_42
    iget-object p4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    .line 1520
    invoke-interface {p4, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->configureExtListen(II)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p2

    .line 1519
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_42 .. :try_end_4b} :catch_4c
    .catchall {:try_start_42 .. :try_end_4b} :catchall_19

    goto :goto_61

    :catch_4c
    move-exception p2

    .line 1522
    :try_start_4d
    const-string p3, "SupplicantP2pIfaceHalHidlImpl"

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1523
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1526
    :goto_61
    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v3

    return p0

    .line 1511
    :cond_67
    :goto_67
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1513
    monitor-exit v3

    return v2

    .line 1527
    :goto_82
    monitor-exit v3
    :try_end_83
    .catchall {:try_start_4d .. :try_end_83} :catchall_19

    throw p0
.end method

.method public connect(Landroid/net/wifi/p2p/WifiP2pConfig;Z)Ljava/lang/String;
    .registers 20

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 975
    const-string v2, "Invalid group owner intent: "

    const-string v3, "ISupplicantP2pIface exception: "

    const-string v4, "connect("

    const-string v5, "Invalid WPS config method: "

    const/4 v6, 0x0

    if-nez v0, :cond_10

    return-object v6

    .line 976
    :cond_10
    iget-object v7, v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v7

    .line 977
    :try_start_13
    const-string v8, "setSsidPostfix"

    invoke-direct {v1, v8}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_20

    monitor-exit v7

    return-object v6

    :catchall_1d
    move-exception v0

    goto/16 :goto_f7

    .line 984
    :cond_20
    iget-object v8, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    if-nez v8, :cond_2d

    .line 985
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    const-string v1, "Could not parse null mac address."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 986
    monitor-exit v7

    return-object v6

    .line 989
    :cond_2d
    iget-object v8, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget v9, v8, Landroid/net/wifi/WpsInfo;->setup:I

    if-nez v9, :cond_44

    iget-object v8, v8, Landroid/net/wifi/WpsInfo;->pin:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_44

    .line 990
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    const-string v1, "Expected empty pin for PBC."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 991
    monitor-exit v7
    :try_end_43
    .catchall {:try_start_13 .. :try_end_43} :catchall_1d

    return-object v6

    .line 996
    :cond_44
    :try_start_44
    iget-object v8, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-static {v8}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v10
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_4a} :catch_ed
    .catchall {:try_start_44 .. :try_end_4a} :catchall_1d

    .line 1002
    :try_start_4a
    iget-object v8, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget v8, v8, Landroid/net/wifi/WpsInfo;->setup:I

    invoke-direct {v1, v8}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->wpsInfoToConfigMethod(I)I

    move-result v11

    const/4 v8, -0x1

    if-ne v11, v8, :cond_6c

    .line 1004
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget v0, v0, Landroid/net/wifi/WpsInfo;->setup:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1005
    monitor-exit v7

    return-object v6

    .line 1008
    :cond_6c
    iget-object v5, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget-object v5, v5, Landroid/net/wifi/WpsInfo;->pin:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_7a

    const-string v5, ""

    :goto_78
    move-object v12, v5

    goto :goto_7f

    :cond_7a
    iget-object v5, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget-object v5, v5, Landroid/net/wifi/WpsInfo;->pin:Ljava/lang/String;

    goto :goto_78

    .line 1009
    :goto_7f
    iget v5, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->netId:I

    const/4 v8, -0x2

    if-ne v5, v8, :cond_87

    const/4 v5, 0x1

    :goto_85
    move v14, v5

    goto :goto_89

    :cond_87
    const/4 v5, 0x0

    goto :goto_85

    .line 1011
    :goto_89
    iget v5, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    if-ltz v5, :cond_d8

    const/16 v8, 0xf

    if-le v5, v8, :cond_92

    goto :goto_d8

    .line 1016
    :cond_92
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_aa
    .catchall {:try_start_4a .. :try_end_aa} :catchall_1d

    .line 1019
    :try_start_aa
    iget-object v9, v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    iget v15, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    new-instance v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda3;

    invoke-direct {v0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    move/from16 v13, p2

    move-object/from16 v16, v0

    invoke-interface/range {v9 .. v16}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->connect([BILjava/lang/String;ZZILcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$connectCallback;)V
    :try_end_ba
    .catch Landroid/os/RemoteException; {:try_start_aa .. :try_end_ba} :catch_bb
    .catchall {:try_start_aa .. :try_end_ba} :catchall_1d

    goto :goto_d0

    :catch_bb
    move-exception v0

    .line 1026
    :try_start_bc
    const-string v4, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1027
    invoke-direct {v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1029
    :goto_d0
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    monitor-exit v7

    return-object v0

    .line 1012
    :cond_d8
    :goto_d8
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1013
    monitor-exit v7

    return-object v6

    :catch_ed
    move-exception v0

    .line 998
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v2, "Could not parse peer mac address."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 999
    monitor-exit v7

    return-object v6

    .line 1030
    :goto_f7
    monitor-exit v7
    :try_end_f8
    .catchall {:try_start_bc .. :try_end_f8} :catchall_1d

    throw v0
.end method

.method public enableWfd(Z)Z
    .registers 7

    .line 2041
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "enableWfd("

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2042
    :try_start_7
    const-string v3, "enableWfd"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_14

    const/4 p0, 0x0

    monitor-exit v2

    return p0

    :catchall_12
    move-exception p0

    goto :goto_4f

    .line 2044
    :cond_14
    new-instance v3, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_7 .. :try_end_2a} :catchall_12

    .line 2047
    :try_start_2a
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->enableWfd(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_33} :catch_34
    .catchall {:try_start_2a .. :try_end_33} :catchall_12

    goto :goto_49

    :catch_34
    move-exception p1

    .line 2049
    :try_start_35
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2050
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2053
    :goto_49
    invoke-virtual {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v2

    return p0

    .line 2054
    :goto_4f
    monitor-exit v2
    :try_end_50
    .catchall {:try_start_35 .. :try_end_50} :catchall_12

    throw p0
.end method

.method public find(I)Z
    .registers 8

    .line 765
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "find("

    const-string v2, "Invalid timeout value: "

    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 766
    :try_start_9
    const-string v4, "find"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_16

    monitor-exit v3

    return v5

    :catchall_14
    move-exception p0

    goto :goto_66

    :cond_16
    if-gez p1, :cond_2b

    .line 769
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 770
    monitor-exit v3

    return v5

    .line 772
    :cond_2b
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_41
    .catchall {:try_start_9 .. :try_end_41} :catchall_14

    .line 774
    :try_start_41
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->find(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_4a
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_4a} :catch_4b
    .catchall {:try_start_41 .. :try_end_4a} :catchall_14

    goto :goto_60

    :catch_4b
    move-exception p1

    .line 776
    :try_start_4c
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 777
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 779
    :goto_60
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v3

    return p0

    .line 780
    :goto_66
    monitor-exit v3
    :try_end_67
    .catchall {:try_start_4c .. :try_end_67} :catchall_14

    throw p0
.end method

.method public find(III)Z
    .registers 4

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public flush()Z
    .registers 7

    .line 834
    const-string v0, "ISupplicantP2pIface exception: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 835
    :try_start_5
    const-string v2, "flush"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_12

    const/4 p0, 0x0

    monitor-exit v1

    return p0

    :catchall_10
    move-exception p0

    goto :goto_3e

    .line 836
    :cond_12
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    const-string v3, "flush()"

    invoke-direct {v2, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_10

    .line 838
    :try_start_19
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->flush()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_22} :catch_23
    .catchall {:try_start_19 .. :try_end_22} :catchall_10

    goto :goto_38

    :catch_23
    move-exception v3

    .line 840
    :try_start_24
    const-string v4, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 841
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 843
    :goto_38
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v1

    return p0

    .line 844
    :goto_3e
    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_24 .. :try_end_3f} :catchall_10

    throw p0
.end method

.method public getClientList(I)Ljava/lang/String;
    .registers 9

    .line 2507
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "getClientList("

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2508
    :try_start_7
    const-string v3, "getClientList"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_14

    monitor-exit v2

    return-object v4

    :catchall_12
    move-exception p0

    goto :goto_80

    .line 2509
    :cond_14
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getNetwork(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;

    move-result-object v3

    if-nez v3, :cond_23

    .line 2511
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Invalid network id "

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2512
    monitor-exit v2

    return-object v4

    .line 2514
    :cond_23
    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v5, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_39
    .catchall {:try_start_7 .. :try_end_39} :catchall_12

    .line 2517
    :try_start_39
    new-instance p1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda19;

    invoke-direct {p1, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {v3, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;->getClientList(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork$getClientListCallback;)V
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_41} :catch_42
    .catchall {:try_start_39 .. :try_end_41} :catchall_12

    goto :goto_57

    :catch_42
    move-exception p1

    .line 2522
    :try_start_43
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2523
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2525
    :goto_57
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    if-nez p0, :cond_5f

    .line 2526
    monitor-exit v2

    return-object v4

    .line 2528
    :cond_5f
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    .line 2529
    invoke-virtual {p0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda20;

    invoke-direct {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda20;-><init>()V

    .line 2530
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string p1, " "

    .line 2531
    invoke-static {p1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    monitor-exit v2

    return-object p0

    .line 2532
    :goto_80
    monitor-exit v2
    :try_end_81
    .catchall {:try_start_43 .. :try_end_81} :catchall_12

    throw p0
.end method

.method public getDeviceAddress()Ljava/lang/String;
    .registers 7

    .line 1226
    const-string v0, "ISupplicantP2pIface exception: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1227
    :try_start_5
    const-string v2, "getDeviceAddress"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_12

    monitor-exit v1

    return-object v3

    :catchall_10
    move-exception p0

    goto :goto_42

    .line 1228
    :cond_12
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    const-string v4, "getDeviceAddress()"

    invoke-direct {v2, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_10

    .line 1230
    :try_start_19
    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda13;

    invoke-direct {v5, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->getDeviceAddress(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$getDeviceAddressCallback;)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_23} :catch_2b
    .catchall {:try_start_19 .. :try_end_23} :catchall_10

    .line 1245
    :try_start_23
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    monitor-exit v1

    return-object p0

    :catch_2b
    move-exception v2

    .line 1240
    const-string v4, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1241
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1242
    monitor-exit v1

    return-object v3

    .line 1246
    :goto_42
    monitor-exit v1
    :try_end_43
    .catchall {:try_start_23 .. :try_end_43} :catchall_10

    throw p0
.end method

.method public getDirInfo()Landroid/net/wifi/p2p/WifiP2pDirInfo;
    .registers 2

    .line 2713
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string v0, "getDirInfo() is not supported."

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getGroupCapability(Ljava/lang/String;)I
    .registers 9

    .line 1450
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "getGroupCapability("

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1451
    :try_start_7
    const-string v3, "getGroupCapability"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, -0x1

    if-nez v3, :cond_14

    .line 1452
    monitor-exit v2

    return v4

    :catchall_12
    move-exception p0

    goto :goto_77

    :cond_14
    if-nez p1, :cond_1f

    .line 1456
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Cannot parse peer mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1457
    monitor-exit v2
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_12

    return v4

    .line 1461
    :cond_1f
    :try_start_1f
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v3
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_23} :catch_6d
    .catchall {:try_start_1f .. :try_end_23} :catchall_12

    .line 1467
    :try_start_23
    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v5, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_39
    .catchall {:try_start_23 .. :try_end_39} :catchall_12

    .line 1470
    :try_start_39
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    new-instance v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda12;

    invoke-direct {v1, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {p1, v3, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->getGroupCapability([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$getGroupCapabilityCallback;)V
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_43} :catch_44
    .catchall {:try_start_39 .. :try_end_43} :catchall_12

    goto :goto_59

    :catch_44
    move-exception p1

    .line 1475
    :try_start_45
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1476
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1479
    :goto_59
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    if-nez p0, :cond_61

    .line 1480
    monitor-exit v2

    return v4

    .line 1483
    :cond_61
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    monitor-exit v2

    return p0

    :catch_6d
    move-exception p0

    .line 1463
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v0, "Could not parse group address."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1464
    monitor-exit v2

    return v4

    .line 1484
    :goto_77
    monitor-exit v2
    :try_end_78
    .catchall {:try_start_45 .. :try_end_78} :catchall_12

    throw p0
.end method

.method public getNfcHandoverRequest()Ljava/lang/String;
    .registers 8

    .line 2360
    const-string v0, "ISupplicantP2pIface exception: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2361
    :try_start_5
    const-string v2, "getNfcHandoverRequest"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_12

    monitor-exit v1

    return-object v3

    :catchall_10
    move-exception p0

    goto :goto_51

    .line 2362
    :cond_12
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    const-string v4, "getNfcHandoverRequest()"

    invoke-direct {v2, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_10

    .line 2365
    :try_start_19
    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda5;

    invoke-direct {v5, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->createNfcHandoverRequestMessage(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$createNfcHandoverRequestMessageCallback;)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_23} :catch_24
    .catchall {:try_start_19 .. :try_end_23} :catchall_10

    goto :goto_39

    :catch_24
    move-exception v4

    .line 2370
    :try_start_25
    const-string v5, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2371
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2373
    :goto_39
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    if-nez p0, :cond_41

    .line 2374
    monitor-exit v1

    return-object v3

    .line 2378
    :cond_41
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p0

    .line 2377
    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object p0

    monitor-exit v1

    return-object p0

    .line 2379
    :goto_51
    monitor-exit v1
    :try_end_52
    .catchall {:try_start_25 .. :try_end_52} :catchall_10

    throw p0
.end method

.method public getNfcHandoverSelect()Ljava/lang/String;
    .registers 8

    .line 2388
    const-string v0, "ISupplicantP2pIface exception: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2389
    :try_start_5
    const-string v2, "getNfcHandoverSelect"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_12

    monitor-exit v1

    return-object v3

    :catchall_10
    move-exception p0

    goto :goto_51

    .line 2390
    :cond_12
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    const-string v4, "getNfcHandoverSelect()"

    invoke-direct {v2, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_10

    .line 2393
    :try_start_19
    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda2;

    invoke-direct {v5, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->createNfcHandoverSelectMessage(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$createNfcHandoverSelectMessageCallback;)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_23} :catch_24
    .catchall {:try_start_19 .. :try_end_23} :catchall_10

    goto :goto_39

    :catch_24
    move-exception v4

    .line 2398
    :try_start_25
    const-string v5, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2399
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2401
    :goto_39
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    if-nez p0, :cond_41

    .line 2402
    monitor-exit v1

    return-object v3

    .line 2406
    :cond_41
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p0

    .line 2405
    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object p0

    monitor-exit v1

    return-object p0

    .line 2407
    :goto_51
    monitor-exit v1
    :try_end_52
    .catchall {:try_start_25 .. :try_end_52} :catchall_10

    throw p0
.end method

.method protected getP2pIfaceMockable(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;
    .registers 2

    .line 557
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    move-result-object p0

    return-object p0
.end method

.method protected getP2pIfaceMockableV1_2()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantP2pIface;
    .registers 1

    .line 562
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 563
    :cond_6
    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantP2pIface;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantP2pIface;

    move-result-object p0

    return-object p0
.end method

.method protected getP2pIfaceMockableV1_4()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIface;
    .registers 1

    .line 569
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 570
    :cond_6
    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIface;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIface;

    move-result-object p0

    return-object p0
.end method

.method protected getP2pNetworkMockable(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantNetwork;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;
    .registers 2

    .line 575
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantNetwork;->asBinder()Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;

    move-result-object p0

    return-object p0
.end method

.method protected getServiceManagerMockable()Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;
    .registers 1

    .line 531
    invoke-static {}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getService()Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    move-result-object p0

    return-object p0
.end method

.method public getSsid(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 1258
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "getSsid("

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1259
    :try_start_7
    const-string v3, "getSsid"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_14

    monitor-exit v2

    return-object v4

    :catchall_12
    move-exception p0

    goto :goto_6c

    :cond_14
    if-nez p1, :cond_1f

    .line 1262
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Cannot parse peer mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1263
    monitor-exit v2
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_12

    return-object v4

    .line 1267
    :cond_1f
    :try_start_1f
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v3
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_23} :catch_62
    .catchall {:try_start_1f .. :try_end_23} :catchall_12

    .line 1273
    :try_start_23
    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v5, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_39
    .catchall {:try_start_23 .. :try_end_39} :catchall_12

    .line 1276
    :try_start_39
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    new-instance v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda11;

    invoke-direct {v1, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {p1, v3, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->getSsid([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$getSsidCallback;)V
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_43} :catch_4b
    .catchall {:try_start_39 .. :try_end_43} :catchall_12

    .line 1295
    :try_start_43
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    monitor-exit v2

    return-object p0

    :catch_4b
    move-exception p1

    .line 1290
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1291
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1292
    monitor-exit v2

    return-object v4

    :catch_62
    move-exception p0

    .line 1269
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v0, "Could not parse mac address."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1270
    monitor-exit v2

    return-object v4

    .line 1296
    :goto_6c
    monitor-exit v2
    :try_end_6d
    .catchall {:try_start_43 .. :try_end_6d} :catchall_12

    throw p0
.end method

.method protected getSupplicantMockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;
    .registers 3

    .line 536
    :try_start_0
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;->getService()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    move-result-object p0
    :try_end_4
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 538
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    const-string v1, "Failed to get ISupplicant"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method protected getSupplicantMockableV1_1()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;
    .registers 4

    .line 545
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 547
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;

    move-result-object p0
    :try_end_9
    .catch Ljava/util/NoSuchElementException; {:try_start_3 .. :try_end_9} :catch_d
    .catchall {:try_start_3 .. :try_end_9} :catchall_b

    :try_start_9
    monitor-exit v0

    return-object p0

    :catchall_b
    move-exception p0

    goto :goto_18

    :catch_d
    move-exception p0

    .line 550
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v2, "Failed to get ISupplicant"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 551
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 553
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_9 .. :try_end_19} :catchall_b

    throw p0
.end method

.method public groupAdd(IZZ)Z
    .registers 8

    .line 1355
    const-string p3, "ISupplicantP2pIface exception: "

    const-string v0, "groupAdd("

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1356
    :try_start_7
    const-string v2, "groupAdd"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_14

    const/4 p0, 0x0

    monitor-exit v1

    return p0

    :catchall_12
    move-exception p0

    goto :goto_57

    .line 1357
    :cond_14
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_32
    .catchall {:try_start_7 .. :try_end_32} :catchall_12

    .line 1360
    :try_start_32
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v0, p2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->addGroup(ZI)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_3b} :catch_3c
    .catchall {:try_start_32 .. :try_end_3b} :catchall_12

    goto :goto_51

    :catch_3c
    move-exception p1

    .line 1362
    :try_start_3d
    const-string p2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1363
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1365
    :goto_51
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v1

    return p0

    .line 1366
    :goto_57
    monitor-exit v1
    :try_end_58
    .catchall {:try_start_3d .. :try_end_58} :catchall_12

    throw p0
.end method

.method public groupAdd(Ljava/lang/String;Ljava/lang/String;IZILjava/lang/String;Z)Z
    .registers 20

    .line 1386
    const-string v1, "ISupplicantP2pIface exception: "

    const-string v0, "groupAdd("

    const-string v2, "\""

    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1387
    :try_start_9
    const-string v4, "groupAdd_1_2"

    .line 1388
    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getSupplicantP2pIfaceAndLogFailureV1_2(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantP2pIface;

    move-result-object v5

    const/4 v4, 0x0

    if-nez v5, :cond_18

    .line 1389
    monitor-exit v3

    return v4

    :catchall_14
    move-exception v0

    move-object p0, v0

    goto/16 :goto_b2

    .line 1391
    :cond_18
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->decodeSsid(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v6
    :try_end_2d
    .catchall {:try_start_9 .. :try_end_2d} :catchall_14

    .line 1394
    :try_start_2d
    invoke-static/range {p6 .. p6}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v10
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_31} :catch_a7
    .catchall {:try_start_2d .. :try_end_31} :catchall_14

    .line 1400
    :try_start_31
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1402
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_49

    const-string p1, "<Empty>"

    goto :goto_4b

    :cond_49
    const-string p1, "<Non-Empty>"

    :goto_4b
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v8, p4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v9, p5

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 p1, p6

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v11, p7

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_82
    .catchall {:try_start_31 .. :try_end_82} :catchall_14

    move-object v7, p2

    .line 1406
    :try_start_83
    invoke-interface/range {v5 .. v11}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantP2pIface;->addGroup_1_2(Ljava/util/ArrayList;Ljava/lang/String;ZI[BZ)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_8a
    .catch Landroid/os/RemoteException; {:try_start_83 .. :try_end_8a} :catch_8b
    .catchall {:try_start_83 .. :try_end_8a} :catchall_14

    goto :goto_a1

    :catch_8b
    move-exception v0

    move-object p1, v0

    .line 1409
    :try_start_8d
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1410
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1412
    :goto_a1
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v3

    return p0

    :catch_a7
    move-exception v0

    move-object p0, v0

    .line 1396
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v0, "Could not parse mac address."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1397
    monitor-exit v3

    return v4

    .line 1413
    :goto_b2
    monitor-exit v3
    :try_end_b3
    .catchall {:try_start_8d .. :try_end_b3} :catchall_14

    throw p0
.end method

.method public groupRemove(Ljava/lang/String;)Z
    .registers 7

    .line 1426
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "groupRemove("

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_c

    return v3

    .line 1427
    :cond_c
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1428
    :try_start_f
    const-string v4, "groupRemove"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1b

    monitor-exit v2

    return v3

    :catchall_19
    move-exception p0

    goto :goto_56

    .line 1429
    :cond_1b
    new-instance v3, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_31
    .catchall {:try_start_f .. :try_end_31} :catchall_19

    .line 1431
    :try_start_31
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->removeGroup(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_3a} :catch_3b
    .catchall {:try_start_31 .. :try_end_3a} :catchall_19

    goto :goto_50

    :catch_3b
    move-exception p1

    .line 1433
    :try_start_3c
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1434
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1436
    :goto_50
    invoke-virtual {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v2

    return p0

    .line 1437
    :goto_56
    monitor-exit v2
    :try_end_57
    .catchall {:try_start_3c .. :try_end_57} :catchall_19

    throw p0
.end method

.method public initialize()Z
    .registers 10

    .line 206
    const-string v0, "Exception while trying to register a listener for ISupplicant service: "

    sget-boolean v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->sVerboseLoggingEnabled:Z

    if-eqz v1, :cond_d

    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v2, "Registering ISupplicant service ready callback."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    :cond_d
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 208
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    const/4 v3, 0x1

    if-eqz v2, :cond_20

    .line 209
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string v0, "Supplicant HAL already initialized."

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    monitor-exit v1

    return v3

    :catchall_1e
    move-exception p0

    goto :goto_72

    :cond_20
    const/4 v2, 0x0

    .line 214
    iput-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    .line 215
    iput-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;
    :try_end_25
    .catchall {:try_start_10 .. :try_end_25} :catchall_1e

    const/4 v4, 0x0

    .line 217
    :try_start_26
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getServiceManagerMockable()Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    move-result-object v5

    iput-object v5, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    if-nez v5, :cond_39

    .line 219
    const-string v2, "SupplicantP2pIfaceHalHidlImpl"

    const-string v3, "Failed to get HIDL Service Manager"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_35} :catch_37
    .catchall {:try_start_26 .. :try_end_35} :catchall_1e

    .line 220
    :try_start_35
    monitor-exit v1
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_1e

    return v4

    :catch_37
    move-exception v2

    goto :goto_5c

    .line 222
    :cond_39
    :try_start_39
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->linkToServiceManagerDeath()Z

    move-result v5
    :try_end_3d
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_3d} :catch_37
    .catchall {:try_start_39 .. :try_end_3d} :catchall_1e

    if-nez v5, :cond_41

    .line 223
    :try_start_3f
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_1e

    return v4

    .line 227
    :cond_41
    :try_start_41
    iget-object v5, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    const-string v6, "android.hardware.wifi.supplicant@1.0::ISupplicant"

    const-string v7, ""

    iget-object v8, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mServiceNotificationCallback:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;

    invoke-interface {v5, v6, v7, v8}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->registerForNotifications(Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;)Z

    move-result v5

    if-nez v5, :cond_5a

    .line 229
    const-string v3, "SupplicantP2pIfaceHalHidlImpl"

    const-string v5, "Failed to register for notifications to android.hardware.wifi.supplicant@1.0::ISupplicant"

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    iput-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;
    :try_end_58
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_58} :catch_37
    .catchall {:try_start_41 .. :try_end_58} :catchall_1e

    .line 232
    :try_start_58
    monitor-exit v1

    return v4

    .line 237
    :cond_5a
    monitor-exit v1

    return v3

    .line 239
    :goto_5c
    const-string v3, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 243
    monitor-exit v1

    return v4

    .line 244
    :goto_72
    monitor-exit v1
    :try_end_73
    .catchall {:try_start_58 .. :try_end_73} :catchall_1e

    throw p0
.end method

.method public initiatorReportNfcHandover(Ljava/lang/String;)Z
    .registers 9

    .line 2416
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "Illegal argument "

    const-string v2, "initiatorReportNfcHandover("

    const/4 v3, 0x0

    if-nez p1, :cond_a

    return v3

    .line 2417
    :cond_a
    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 2418
    :try_start_d
    const-string v5, "initiatorReportNfcHandover"

    invoke-direct {p0, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_19

    monitor-exit v4

    return v3

    :catchall_17
    move-exception p0

    goto :goto_6a

    .line 2419
    :cond_19
    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_2f
    .catchall {:try_start_d .. :try_end_2f} :catchall_17

    .line 2422
    :try_start_2f
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    .line 2423
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v6

    .line 2422
    invoke-interface {v2, v6}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->reportNfcHandoverInitiation(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v2

    invoke-virtual {v5, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_2f .. :try_end_40} :catch_43
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2f .. :try_end_40} :catch_41
    .catchall {:try_start_2f .. :try_end_40} :catchall_17

    goto :goto_64

    :catch_41
    move-exception p0

    goto :goto_45

    :catch_43
    move-exception p1

    goto :goto_50

    .line 2429
    :goto_45
    :try_start_45
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2430
    monitor-exit v4

    return v3

    .line 2426
    :goto_50
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2427
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2432
    :goto_64
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v4

    return p0

    .line 2433
    :goto_6a
    monitor-exit v4
    :try_end_6b
    .catchall {:try_start_45 .. :try_end_6b} :catchall_17

    throw p0
.end method

.method public invite(Landroid/net/wifi/p2p/WifiP2pGroup;Ljava/lang/String;)Z
    .registers 10

    .line 1126
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "invite("

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_c

    return v3

    .line 1127
    :cond_c
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1128
    :try_start_f
    const-string v4, "invite"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1c

    monitor-exit v2

    return v3

    :catchall_19
    move-exception p0

    goto/16 :goto_cd

    :cond_1c
    if-nez p1, :cond_27

    .line 1130
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Cannot invite to null group."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1131
    monitor-exit v2

    return v3

    .line 1134
    :cond_27
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v4

    if-nez v4, :cond_36

    .line 1135
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Cannot invite to group with null owner."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1136
    monitor-exit v2

    return v3

    .line 1139
    :cond_36
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v4

    iget-object v4, v4, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    if-nez v4, :cond_47

    .line 1140
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Group owner has no mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1141
    monitor-exit v2
    :try_end_46
    .catchall {:try_start_f .. :try_end_46} :catchall_19

    return v3

    .line 1146
    :cond_47
    :try_start_47
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v4

    iget-object v4, v4, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-static {v4}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v4
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_51} :catch_c3
    .catchall {:try_start_47 .. :try_end_51} :catchall_19

    if-nez p2, :cond_5c

    .line 1153
    :try_start_53
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Cannot parse peer mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1154
    monitor-exit v2
    :try_end_5b
    .catchall {:try_start_53 .. :try_end_5b} :catchall_19

    return v3

    .line 1159
    :cond_5c
    :try_start_5c
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v3
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_60} :catch_b9
    .catchall {:try_start_5c .. :try_end_60} :catchall_19

    .line 1165
    :try_start_60
    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1166
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getInterface()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v1

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v5, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_90
    .catchall {:try_start_60 .. :try_end_90} :catchall_19

    .line 1169
    :try_start_90
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    .line 1170
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getInterface()Ljava/lang/String;

    move-result-object p1

    .line 1169
    invoke-interface {p2, p1, v4, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->invite(Ljava/lang/String;[B[B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v5, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_9d
    .catch Landroid/os/RemoteException; {:try_start_90 .. :try_end_9d} :catch_9e
    .catchall {:try_start_90 .. :try_end_9d} :catchall_19

    goto :goto_b3

    :catch_9e
    move-exception p1

    .line 1172
    :try_start_9f
    const-string p2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1173
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1175
    :goto_b3
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v2

    return p0

    :catch_b9
    move-exception p0

    .line 1161
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string p2, "Peer mac address parse error."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1162
    monitor-exit v2

    return v3

    :catch_c3
    move-exception p0

    .line 1148
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string p2, "Group owner mac address parse error."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1149
    monitor-exit v2

    return v3

    .line 1176
    :goto_cd
    monitor-exit v2
    :try_end_ce
    .catchall {:try_start_9f .. :try_end_ce} :catchall_19

    throw p0
.end method

.method public isInitializationComplete()Z
    .registers 1

    .line 505
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public isInitializationStarted()Z
    .registers 2

    .line 495
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 496
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    if-eqz p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    .line 497
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public loadGroups(Landroid/net/wifi/p2p/WifiP2pGroupList;)Z
    .registers 12

    .line 2175
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2176
    :try_start_3
    const-string v1, "loadGroups"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_11

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto/16 :goto_1dd

    .line 2177
    :cond_11
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->listNetworks()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1db

    .line 2178
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1f

    goto/16 :goto_1db

    .line 2181
    :cond_1f
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 2182
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getNetwork(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;

    move-result-object v3

    if-nez v3, :cond_50

    .line 2184
    const-string v3, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to retrieve network object for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23

    .line 2187
    :cond_50
    new-instance v4, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isCurrent("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_6b
    .catchall {:try_start_3 .. :try_end_6b} :catchall_e

    .line 2190
    :try_start_6b
    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda7;

    invoke-direct {v5, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {v3, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;->isCurrent(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork$isCurrentCallback;)V
    :try_end_73
    .catch Landroid/os/RemoteException; {:try_start_6b .. :try_end_73} :catch_74
    .catchall {:try_start_6b .. :try_end_73} :catchall_e

    goto :goto_8e

    :catch_74
    move-exception v5

    .line 2195
    :try_start_75
    const-string v6, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ISupplicantP2pIface exception: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2196
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2200
    :goto_8e
    invoke-virtual {v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result v5

    if-eqz v5, :cond_1cf

    invoke-virtual {v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_a2

    goto/16 :goto_1cf

    .line 2205
    :cond_a2
    new-instance v4, Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-direct {v4}, Landroid/net/wifi/p2p/WifiP2pGroup;-><init>()V

    .line 2206
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/net/wifi/p2p/WifiP2pGroup;->setNetworkId(I)V

    .line 2209
    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getSsid("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_c9
    .catchall {:try_start_75 .. :try_end_c9} :catchall_e

    .line 2212
    :try_start_c9
    new-instance v6, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda8;

    invoke-direct {v6, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {v3, v6}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;->getSsid(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork$getSsidCallback;)V
    :try_end_d1
    .catch Landroid/os/RemoteException; {:try_start_c9 .. :try_end_d1} :catch_d2
    .catchall {:try_start_c9 .. :try_end_d1} :catchall_e

    goto :goto_ec

    :catch_d2
    move-exception v6

    .line 2217
    :try_start_d3
    const-string v7, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "ISupplicantP2pIface exception: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2218
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2220
    :goto_ec
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result v6

    if-eqz v6, :cond_115

    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_115

    .line 2221
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_115

    .line 2223
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->encodeSsid(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v5

    .line 2222
    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->removeEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/net/wifi/p2p/WifiP2pGroup;->setNetworkName(Ljava/lang/String;)V

    .line 2226
    :cond_115
    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getBssid("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_130
    .catchall {:try_start_d3 .. :try_end_130} :catchall_e

    .line 2229
    :try_start_130
    new-instance v6, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda9;

    invoke-direct {v6, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {v3, v6}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;->getBssid(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork$getBssidCallback;)V
    :try_end_138
    .catch Landroid/os/RemoteException; {:try_start_130 .. :try_end_138} :catch_139
    .catchall {:try_start_130 .. :try_end_138} :catchall_e

    goto :goto_153

    :catch_139
    move-exception v6

    .line 2234
    :try_start_13a
    const-string v7, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "ISupplicantP2pIface exception: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2235
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2237
    :goto_153
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result v6

    if-eqz v6, :cond_179

    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-static {v6}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([B)Z

    move-result v6

    if-nez v6, :cond_179

    .line 2238
    new-instance v6, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {v6}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 2240
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 2241
    invoke-virtual {v4, v6}, Landroid/net/wifi/p2p/WifiP2pGroup;->setOwner(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    .line 2244
    :cond_179
    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isGo("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_194
    .catchall {:try_start_13a .. :try_end_194} :catchall_e

    .line 2247
    :try_start_194
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda10;

    invoke-direct {v2, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {v3, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;->isGo(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork$isGoCallback;)V
    :try_end_19c
    .catch Landroid/os/RemoteException; {:try_start_194 .. :try_end_19c} :catch_19d
    .catchall {:try_start_194 .. :try_end_19c} :catchall_e

    goto :goto_1b7

    :catch_19d
    move-exception v2

    .line 2252
    :try_start_19e
    const-string v3, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ISupplicantP2pIface exception: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2253
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2255
    :goto_1b7
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_1ca

    .line 2256
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v4, v2}, Landroid/net/wifi/p2p/WifiP2pGroup;->setIsGroupOwner(Z)V

    .line 2258
    :cond_1ca
    invoke-virtual {p1, v4}, Landroid/net/wifi/p2p/WifiP2pGroupList;->add(Landroid/net/wifi/p2p/WifiP2pGroup;)V

    goto/16 :goto_23

    .line 2201
    :cond_1cf
    :goto_1cf
    const-string v2, "SupplicantP2pIfaceHalHidlImpl"

    const-string v3, "Skipping current network"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_23

    .line 2260
    :cond_1d8
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 2179
    :cond_1db
    :goto_1db
    monitor-exit v0

    return v2

    .line 2260
    :goto_1dd
    monitor-exit v0
    :try_end_1de
    .catchall {:try_start_19e .. :try_end_1de} :catchall_e

    throw p0
.end method

.method public provisionDiscovery(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 9

    .line 1069
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "provisionDiscovery("

    const-string v2, "Unrecognized WPS configuration method: "

    const/4 v3, 0x0

    if-nez p1, :cond_a

    return v3

    .line 1070
    :cond_a
    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 1071
    :try_start_d
    const-string v5, "provisionDiscovery"

    invoke-direct {p0, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1a

    monitor-exit v4

    return v3

    :catchall_17
    move-exception p0

    goto/16 :goto_a9

    .line 1073
    :cond_1a
    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget v5, v5, Landroid/net/wifi/WpsInfo;->setup:I

    invoke-direct {p0, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->wpsInfoToConfigMethod(I)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_3c

    .line 1075
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget p1, p1, Landroid/net/wifi/WpsInfo;->setup:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1076
    monitor-exit v4

    return v3

    :cond_3c
    const/4 v2, 0x2

    const/4 v6, 0x1

    if-ne v5, v6, :cond_42

    move v5, v2

    goto :goto_45

    :cond_42
    if-ne v5, v2, :cond_45

    move v5, v6

    .line 1086
    :cond_45
    :goto_45
    iget-object v2, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    if-nez v2, :cond_52

    .line 1087
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Cannot parse null mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1088
    monitor-exit v4
    :try_end_51
    .catchall {:try_start_d .. :try_end_51} :catchall_17

    return v3

    .line 1092
    :cond_52
    :try_start_52
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_56} :catch_9f
    .catchall {:try_start_52 .. :try_end_56} :catchall_17

    .line 1098
    :try_start_56
    new-instance v3, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget p1, p1, Landroid/net/wifi/WpsInfo;->setup:I

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_7a
    .catchall {:try_start_56 .. :try_end_7a} :catchall_17

    .line 1101
    :try_start_7a
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {p1, v2, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->provisionDiscovery([BI)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_83
    .catch Landroid/os/RemoteException; {:try_start_7a .. :try_end_83} :catch_84
    .catchall {:try_start_7a .. :try_end_83} :catchall_17

    goto :goto_99

    :catch_84
    move-exception p1

    .line 1103
    :try_start_85
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1104
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1107
    :goto_99
    invoke-virtual {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v4

    return p0

    :catch_9f
    move-exception p0

    .line 1094
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v0, "Could not parse peer mac address."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1095
    monitor-exit v4

    return v3

    .line 1108
    :goto_a9
    monitor-exit v4
    :try_end_aa
    .catchall {:try_start_85 .. :try_end_aa} :catchall_17

    throw p0
.end method

.method public registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;)Z
    .registers 7

    .line 711
    const-string v0, "ISupplicantP2pIface exception: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 712
    :try_start_5
    const-string v2, "registerCallback"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_12

    const/4 p0, 0x0

    monitor-exit v1

    return p0

    :catchall_10
    move-exception p0

    goto :goto_3e

    .line 713
    :cond_12
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    const-string v3, "registerCallback()"

    invoke-direct {v2, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_10

    .line 715
    :try_start_19
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v3, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_22} :catch_23
    .catchall {:try_start_19 .. :try_end_22} :catchall_10

    goto :goto_38

    :catch_23
    move-exception p1

    .line 717
    :try_start_24
    const-string v3, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 718
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 720
    :goto_38
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v1

    return p0

    .line 721
    :goto_3e
    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_24 .. :try_end_3f} :catchall_10

    throw p0
.end method

.method public registerCallbackV1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback;)Z
    .registers 7

    .line 739
    const-string v0, "ISupplicantP2pIface exception: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 740
    :try_start_5
    const-string v2, "registerCallbackV1_4"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_12

    monitor-exit v1

    return v3

    :catchall_10
    move-exception p0

    goto :goto_44

    .line 742
    :cond_12
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getP2pIfaceMockableV1_4()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIface;

    move-result-object v2

    if-nez v2, :cond_1a

    .line 743
    monitor-exit v1

    return v3

    .line 744
    :cond_1a
    new-instance v3, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultV1_4;

    const-string v4, "registerCallbackV1_4()"

    invoke-direct {v3, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultV1_4;-><init>(Ljava/lang/String;)V
    :try_end_21
    .catchall {:try_start_5 .. :try_end_21} :catchall_10

    .line 747
    :try_start_21
    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIface;->registerCallback_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_28} :catch_29
    .catchall {:try_start_21 .. :try_end_28} :catchall_10

    goto :goto_3e

    :catch_29
    move-exception p1

    .line 749
    :try_start_2a
    const-string v2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 752
    :goto_3e
    invoke-virtual {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v1

    return p0

    .line 753
    :goto_44
    monitor-exit v1
    :try_end_45
    .catchall {:try_start_2a .. :try_end_45} :catchall_10

    throw p0
.end method

.method public reinvoke(ILjava/lang/String;I)Z
    .registers 9

    .line 1311
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "reinvoke("

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_86

    if-gez p1, :cond_f

    goto/16 :goto_86

    :cond_f
    if-ltz p3, :cond_19

    .line 1313
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Reinvoke with dikId is not supported."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 1316
    :cond_19
    iget-object p3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p3

    .line 1317
    :try_start_1c
    const-string v2, "reinvoke"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_28

    monitor-exit p3

    return v3

    :catchall_26
    move-exception p0

    goto :goto_84

    :cond_28
    if-nez p2, :cond_33

    .line 1319
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Cannot parse peer mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1320
    monitor-exit p3
    :try_end_32
    .catchall {:try_start_1c .. :try_end_32} :catchall_26

    return v3

    .line 1324
    :cond_33
    :try_start_33
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_37} :catch_7a
    .catchall {:try_start_33 .. :try_end_37} :catchall_26

    .line 1330
    :try_start_37
    new-instance v3, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v3, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_55
    .catchall {:try_start_37 .. :try_end_55} :catchall_26

    .line 1333
    :try_start_55
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {p2, p1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->reinvoke(I[B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_5e
    .catch Landroid/os/RemoteException; {:try_start_55 .. :try_end_5e} :catch_5f
    .catchall {:try_start_55 .. :try_end_5e} :catchall_26

    goto :goto_74

    :catch_5f
    move-exception p1

    .line 1335
    :try_start_60
    const-string p2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1336
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1339
    :goto_74
    invoke-virtual {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit p3

    return p0

    :catch_7a
    move-exception p0

    .line 1326
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string p2, "Could not parse mac address."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1327
    monitor-exit p3

    return v3

    .line 1340
    :goto_84
    monitor-exit p3
    :try_end_85
    .catchall {:try_start_60 .. :try_end_85} :catchall_26

    throw p0

    :cond_86
    :goto_86
    return v3
.end method

.method public reject(Ljava/lang/String;)Z
    .registers 8

    .line 1191
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "reject("

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1192
    :try_start_7
    const-string v3, "reject"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_14

    monitor-exit v2

    return v4

    :catchall_12
    move-exception p0

    goto :goto_68

    :cond_14
    if-nez p1, :cond_1f

    .line 1195
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Cannot parse rejected peer\'s mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1196
    monitor-exit v2
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_12

    return v4

    .line 1200
    :cond_1f
    :try_start_1f
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v3
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_23} :catch_5e
    .catchall {:try_start_1f .. :try_end_23} :catchall_12

    .line 1206
    :try_start_23
    new-instance v4, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v4, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_39
    .catchall {:try_start_23 .. :try_end_39} :catchall_12

    .line 1209
    :try_start_39
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {p1, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->reject([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v4, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_42
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_42} :catch_43
    .catchall {:try_start_39 .. :try_end_42} :catchall_12

    goto :goto_58

    :catch_43
    move-exception p1

    .line 1211
    :try_start_44
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1212
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1215
    :goto_58
    invoke-virtual {v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v2

    return p0

    :catch_5e
    move-exception p0

    .line 1202
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v0, "Could not parse peer mac address."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1203
    monitor-exit v2

    return v4

    .line 1216
    :goto_68
    monitor-exit v2
    :try_end_69
    .catchall {:try_start_44 .. :try_end_69} :catchall_12

    throw p0
.end method

.method public removeClient(Ljava/lang/String;Z)Z
    .registers 3

    .line 2624
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "removeClient() is not supported."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public removeNetwork(I)Z
    .registers 7

    .line 2101
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "removeNetwork("

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2102
    :try_start_7
    const-string v3, "removeNetwork"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_14

    const/4 p0, 0x0

    monitor-exit v2

    return p0

    :catchall_12
    move-exception p0

    goto :goto_4f

    .line 2104
    :cond_14
    new-instance v3, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_7 .. :try_end_2a} :catchall_12

    .line 2107
    :try_start_2a
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->removeNetwork(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_33} :catch_34
    .catchall {:try_start_2a .. :try_end_33} :catchall_12

    goto :goto_49

    :catch_34
    move-exception p1

    .line 2109
    :try_start_35
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2110
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2113
    :goto_49
    invoke-virtual {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v2

    return p0

    .line 2114
    :goto_4f
    monitor-exit v2
    :try_end_50
    .catchall {:try_start_35 .. :try_end_50} :catchall_12

    throw p0
.end method

.method public requestServiceDiscovery(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 1772
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "requestServiceDiscovery("

    const-string v2, "Cannot parse service discovery query: "

    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1773
    :try_start_9
    const-string v4, "requestServiceDiscovery"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_17

    monitor-exit v3

    return-object v5

    :catchall_14
    move-exception p0

    goto/16 :goto_a5

    :cond_17
    if-nez p1, :cond_22

    .line 1776
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Cannot parse peer mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1777
    monitor-exit v3
    :try_end_21
    .catchall {:try_start_9 .. :try_end_21} :catchall_14

    return-object v5

    .line 1781
    :cond_22
    :try_start_22
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v4
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_26} :catch_9b
    .catchall {:try_start_22 .. :try_end_26} :catchall_14

    if-nez p2, :cond_3b

    .line 1788
    :try_start_28
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1789
    monitor-exit v3
    :try_end_3a
    .catchall {:try_start_28 .. :try_end_3a} :catchall_14

    return-object v5

    .line 1793
    :cond_3b
    :try_start_3b
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v2
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_43} :catch_91
    .catchall {:try_start_3b .. :try_end_43} :catchall_14

    .line 1799
    :try_start_43
    new-instance v6, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v6, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_61
    .catchall {:try_start_43 .. :try_end_61} :catchall_14

    .line 1802
    :try_start_61
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    new-instance p2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda15;

    invoke-direct {p2, v6}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {p1, v4, v2, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->requestServiceDiscovery([BLjava/util/ArrayList;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$requestServiceDiscoveryCallback;)V
    :try_end_6b
    .catch Landroid/os/RemoteException; {:try_start_61 .. :try_end_6b} :catch_6c
    .catchall {:try_start_61 .. :try_end_6b} :catchall_14

    goto :goto_81

    :catch_6c
    move-exception p1

    .line 1808
    :try_start_6d
    const-string p2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1809
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1812
    :goto_81
    invoke-virtual {v6}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    if-nez p0, :cond_8b

    .line 1813
    monitor-exit v3

    return-object v5

    .line 1814
    :cond_8b
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v3

    return-object p0

    :catch_91
    move-exception p0

    .line 1795
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string p2, "Could not parse service query."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1796
    monitor-exit v3

    return-object v5

    :catch_9b
    move-exception p0

    .line 1783
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string p2, "Could not process peer MAC address."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1784
    monitor-exit v3

    return-object v5

    .line 1815
    :goto_a5
    monitor-exit v3
    :try_end_a6
    .catchall {:try_start_6d .. :try_end_a6} :catchall_14

    throw p0
.end method

.method public responderReportNfcHandover(Ljava/lang/String;)Z
    .registers 9

    .line 2442
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "Illegal argument "

    const-string v2, "responderReportNfcHandover("

    const/4 v3, 0x0

    if-nez p1, :cond_a

    return v3

    .line 2443
    :cond_a
    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 2444
    :try_start_d
    const-string v5, "responderReportNfcHandover"

    invoke-direct {p0, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_19

    monitor-exit v4

    return v3

    :catchall_17
    move-exception p0

    goto :goto_6a

    .line 2445
    :cond_19
    new-instance v5, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_2f
    .catchall {:try_start_d .. :try_end_2f} :catchall_17

    .line 2448
    :try_start_2f
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    .line 2449
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v6

    .line 2448
    invoke-interface {v2, v6}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->reportNfcHandoverResponse(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v2

    invoke-virtual {v5, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_2f .. :try_end_40} :catch_43
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2f .. :try_end_40} :catch_41
    .catchall {:try_start_2f .. :try_end_40} :catchall_17

    goto :goto_64

    :catch_41
    move-exception p0

    goto :goto_45

    :catch_43
    move-exception p1

    goto :goto_50

    .line 2455
    :goto_45
    :try_start_45
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2456
    monitor-exit v4

    return v3

    .line 2452
    :goto_50
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2453
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2458
    :goto_64
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v4

    return p0

    .line 2459
    :goto_6a
    monitor-exit v4
    :try_end_6b
    .catchall {:try_start_45 .. :try_end_6b} :catchall_17

    throw p0
.end method

.method public saveConfig()Z
    .registers 7

    .line 2541
    const-string v0, "ISupplicantP2pIface exception: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2542
    :try_start_5
    const-string v2, "saveConfig"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_12

    const/4 p0, 0x0

    monitor-exit v1

    return p0

    :catchall_10
    move-exception p0

    goto :goto_3e

    .line 2543
    :cond_12
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    const-string v3, "saveConfig()"

    invoke-direct {v2, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_10

    .line 2545
    :try_start_19
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->saveConfig()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_22} :catch_23
    .catchall {:try_start_19 .. :try_end_22} :catchall_10

    goto :goto_38

    :catch_23
    move-exception v3

    .line 2547
    :try_start_24
    const-string v4, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2548
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2550
    :goto_38
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v1

    return p0

    .line 2551
    :goto_3e
    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_24 .. :try_end_3f} :catchall_10

    throw p0
.end method

.method public serviceAdd(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z
    .registers 13

    .line 1621
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1622
    :try_start_3
    const-string v1, "serviceAdd"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_11

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto/16 :goto_150

    :cond_11
    if-nez p1, :cond_1c

    .line 1625
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Null service info passed."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1626
    monitor-exit v0

    return v2

    .line 1629
    :cond_1c
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;->getSupplicantQueryList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_14e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_3c

    .line 1631
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Invalid service description (null)."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1632
    monitor-exit v0

    return v2

    .line 1635
    :cond_3c
    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 1636
    array-length v5, v4

    const/4 v6, 0x3

    if-ge v5, v6, :cond_5e

    .line 1637
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Service specification invalid: "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1638
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_3 .. :try_end_5d} :catchall_e

    return v2

    :cond_5e
    const/4 v5, 0x0

    .line 1643
    :try_start_5f
    const-string v6, "upnp"

    aget-object v7, v4, v2

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_67
    .catch Landroid/os/RemoteException; {:try_start_5f .. :try_end_67} :catch_ab
    .catchall {:try_start_5f .. :try_end_67} :catchall_e

    const/4 v7, 0x2

    if-eqz v6, :cond_c7

    .line 1646
    :try_start_6a
    aget-object v6, v4, v3

    const/16 v8, 0x10

    invoke-static {v6, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_72
    .catch Ljava/lang/NumberFormatException; {:try_start_6a .. :try_end_72} :catch_ae
    .catch Landroid/os/RemoteException; {:try_start_6a .. :try_end_72} :catch_ab
    .catchall {:try_start_6a .. :try_end_72} :catchall_e

    .line 1652
    :try_start_72
    new-instance v6, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "addUpnpService("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v4, v3

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v4, v7

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_99
    .catch Landroid/os/RemoteException; {:try_start_72 .. :try_end_99} :catch_ab
    .catchall {:try_start_72 .. :try_end_99} :catchall_e

    .line 1654
    :try_start_99
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    aget-object v4, v4, v7

    invoke-interface {v3, v1, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->addUpnpService(ILjava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_a4
    .catch Landroid/os/RemoteException; {:try_start_99 .. :try_end_a4} :catch_a7
    .catchall {:try_start_99 .. :try_end_a4} :catchall_e

    move-object v5, v6

    goto/16 :goto_144

    :catch_a7
    move-exception v1

    move-object v5, v6

    goto/16 :goto_12b

    :catch_ab
    move-exception v1

    goto/16 :goto_12b

    :catch_ae
    move-exception v3

    .line 1648
    :try_start_af
    const-string v4, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "UPnP Service specification invalid: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_c5
    .catch Landroid/os/RemoteException; {:try_start_af .. :try_end_c5} :catch_ab
    .catchall {:try_start_af .. :try_end_c5} :catchall_e

    .line 1649
    :try_start_c5
    monitor-exit v0
    :try_end_c6
    .catchall {:try_start_c5 .. :try_end_c6} :catchall_e

    return v2

    .line 1655
    :cond_c7
    :try_start_c7
    const-string v1, "bonjour"

    aget-object v6, v4, v2

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_129

    .line 1656
    aget-object v1, v4, v3

    if-eqz v1, :cond_144

    aget-object v6, v4, v7
    :try_end_d7
    .catch Landroid/os/RemoteException; {:try_start_c7 .. :try_end_d7} :catch_ab
    .catchall {:try_start_c7 .. :try_end_d7} :catchall_e

    if-eqz v6, :cond_144

    .line 1661
    :try_start_d9
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v1

    .line 1660
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v1

    .line 1662
    aget-object v6, v4, v7

    .line 1663
    invoke-static {v6}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v6

    .line 1662
    invoke-static {v6}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v6
    :try_end_eb
    .catch Ljava/lang/Exception; {:try_start_d9 .. :try_end_eb} :catch_120
    .catchall {:try_start_d9 .. :try_end_eb} :catchall_e

    .line 1668
    :try_start_eb
    new-instance v8, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "addBonjourService("

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v4, v3

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v4, v7

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v8, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_112
    .catch Landroid/os/RemoteException; {:try_start_eb .. :try_end_112} :catch_ab
    .catchall {:try_start_eb .. :try_end_112} :catchall_e

    .line 1670
    :try_start_112
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    .line 1671
    invoke-interface {v3, v1, v6}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->addBonjourService(Ljava/util/ArrayList;Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v1

    .line 1670
    invoke-virtual {v8, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_11b
    .catch Landroid/os/RemoteException; {:try_start_112 .. :try_end_11b} :catch_11d
    .catchall {:try_start_112 .. :try_end_11b} :catchall_e

    move-object v5, v8

    goto :goto_144

    :catch_11d
    move-exception v1

    move-object v5, v8

    goto :goto_12b

    .line 1665
    :catch_120
    :try_start_120
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v3, "Invalid bonjour service description."

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_127
    .catch Landroid/os/RemoteException; {:try_start_120 .. :try_end_127} :catch_ab
    .catchall {:try_start_120 .. :try_end_127} :catchall_e

    .line 1666
    :try_start_127
    monitor-exit v0

    return v2

    .line 1674
    :cond_129
    monitor-exit v0

    return v2

    .line 1677
    :goto_12b
    const-string v3, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ISupplicantP2pIface exception: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1678
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    :cond_144
    :goto_144
    if-eqz v5, :cond_14c

    .line 1681
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result v1

    if-nez v1, :cond_24

    :cond_14c
    monitor-exit v0

    return v2

    .line 1684
    :cond_14e
    monitor-exit v0

    return v3

    .line 1685
    :goto_150
    monitor-exit v0
    :try_end_151
    .catchall {:try_start_127 .. :try_end_151} :catchall_e

    throw p0
.end method

.method public serviceFlush()Z
    .registers 7

    .line 855
    const-string v0, "ISupplicantP2pIface exception: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 856
    :try_start_5
    const-string v2, "serviceFlush"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_12

    const/4 p0, 0x0

    monitor-exit v1

    return p0

    :catchall_10
    move-exception p0

    goto :goto_3e

    .line 857
    :cond_12
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    const-string v3, "serviceFlush()"

    invoke-direct {v2, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_10

    .line 859
    :try_start_19
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->flushServices()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_22} :catch_23
    .catchall {:try_start_19 .. :try_end_22} :catchall_10

    goto :goto_38

    :catch_23
    move-exception v3

    .line 861
    :try_start_24
    const-string v4, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 862
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 864
    :goto_38
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v1

    return p0

    .line 865
    :goto_3e
    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_24 .. :try_end_3f} :catchall_10

    throw p0
.end method

.method public serviceRemove(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z
    .registers 11

    .line 1697
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1698
    :try_start_3
    const-string v1, "serviceRemove"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_11

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto/16 :goto_14c

    :cond_11
    if-nez p1, :cond_1c

    .line 1701
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Null service info passed."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1702
    monitor-exit v0

    return v2

    .line 1705
    :cond_1c
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;->getSupplicantQueryList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_14a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_3c

    .line 1707
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Invalid service description (null)."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1708
    monitor-exit v0

    return v2

    .line 1711
    :cond_3c
    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 1712
    array-length v5, v4

    const/4 v6, 0x3

    if-ge v5, v6, :cond_5e

    .line 1713
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Service specification invalid: "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1714
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_3 .. :try_end_5d} :catchall_e

    return v2

    :cond_5e
    const/4 v5, 0x0

    .line 1719
    :try_start_5f
    const-string v6, "upnp"

    aget-object v7, v4, v2

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_67
    .catch Landroid/os/RemoteException; {:try_start_5f .. :try_end_67} :catch_ab
    .catchall {:try_start_5f .. :try_end_67} :catchall_e

    if-eqz v6, :cond_c7

    .line 1722
    :try_start_69
    aget-object v6, v4, v3

    const/16 v7, 0x10

    invoke-static {v6, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_71
    .catch Ljava/lang/NumberFormatException; {:try_start_69 .. :try_end_71} :catch_ae
    .catch Landroid/os/RemoteException; {:try_start_69 .. :try_end_71} :catch_ab
    .catchall {:try_start_69 .. :try_end_71} :catchall_e

    .line 1727
    :try_start_71
    new-instance v6, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "removeUpnpService("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v4, v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    aget-object v8, v4, v3

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ")"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_99
    .catch Landroid/os/RemoteException; {:try_start_71 .. :try_end_99} :catch_ab
    .catchall {:try_start_71 .. :try_end_99} :catchall_e

    .line 1729
    :try_start_99
    iget-object v5, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    aget-object v3, v4, v3

    invoke-interface {v5, v1, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->removeUpnpService(ILjava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_a4
    .catch Landroid/os/RemoteException; {:try_start_99 .. :try_end_a4} :catch_a7
    .catchall {:try_start_99 .. :try_end_a4} :catchall_e

    :goto_a4
    move-object v5, v6

    goto/16 :goto_140

    :catch_a7
    move-exception v1

    move-object v5, v6

    goto/16 :goto_127

    :catch_ab
    move-exception v1

    goto/16 :goto_127

    :catch_ae
    move-exception v3

    .line 1724
    :try_start_af
    const-string v4, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "UPnP Service specification invalid: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_c5
    .catch Landroid/os/RemoteException; {:try_start_af .. :try_end_c5} :catch_ab
    .catchall {:try_start_af .. :try_end_c5} :catchall_e

    .line 1725
    :try_start_c5
    monitor-exit v0
    :try_end_c6
    .catchall {:try_start_c5 .. :try_end_c6} :catchall_e

    return v2

    .line 1730
    :cond_c7
    :try_start_c7
    const-string v1, "bonjour"

    aget-object v6, v4, v2

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10d

    .line 1731
    aget-object v1, v4, v3
    :try_end_d3
    .catch Landroid/os/RemoteException; {:try_start_c7 .. :try_end_d3} :catch_ab
    .catchall {:try_start_c7 .. :try_end_d3} :catchall_e

    if-eqz v1, :cond_140

    .line 1735
    :try_start_d5
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v1

    .line 1734
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v1
    :try_end_dd
    .catch Ljava/lang/Exception; {:try_start_d5 .. :try_end_dd} :catch_104
    .catchall {:try_start_d5 .. :try_end_dd} :catchall_e

    .line 1740
    :try_start_dd
    new-instance v6, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "removeBonjourService("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v4, v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_fa
    .catch Landroid/os/RemoteException; {:try_start_dd .. :try_end_fa} :catch_ab
    .catchall {:try_start_dd .. :try_end_fa} :catchall_e

    .line 1741
    :try_start_fa
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v3, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->removeBonjourService(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_103
    .catch Landroid/os/RemoteException; {:try_start_fa .. :try_end_103} :catch_a7
    .catchall {:try_start_fa .. :try_end_103} :catchall_e

    goto :goto_a4

    .line 1737
    :catch_104
    :try_start_104
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v3, "Invalid bonjour service description."

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10b
    .catch Landroid/os/RemoteException; {:try_start_104 .. :try_end_10b} :catch_ab
    .catchall {:try_start_104 .. :try_end_10b} :catchall_e

    .line 1738
    :try_start_10b
    monitor-exit v0
    :try_end_10c
    .catchall {:try_start_10b .. :try_end_10c} :catchall_e

    return v2

    .line 1744
    :cond_10d
    :try_start_10d
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unknown / unsupported P2P service requested: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_125
    .catch Landroid/os/RemoteException; {:try_start_10d .. :try_end_125} :catch_ab
    .catchall {:try_start_10d .. :try_end_125} :catchall_e

    .line 1745
    :try_start_125
    monitor-exit v0

    return v2

    .line 1748
    :goto_127
    const-string v3, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ISupplicantP2pIface exception: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1749
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    :cond_140
    :goto_140
    if-eqz v5, :cond_148

    .line 1752
    invoke-virtual {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result v1

    if-nez v1, :cond_24

    :cond_148
    monitor-exit v0

    return v2

    .line 1755
    :cond_14a
    monitor-exit v0

    return v3

    .line 1756
    :goto_14c
    monitor-exit v0
    :try_end_14d
    .catchall {:try_start_125 .. :try_end_14d} :catchall_e

    throw p0
.end method

.method public setClientList(ILjava/lang/String;)Z
    .registers 9

    .line 2470
    const-string v0, "setClientList("

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2471
    :try_start_5
    const-string v2, "setClientList"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_13

    monitor-exit v1

    return v3

    :catchall_10
    move-exception p0

    goto/16 :goto_b9

    .line 2472
    :cond_13
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 2473
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Invalid client list"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2474
    monitor-exit v1

    return v3

    .line 2476
    :cond_22
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getNetwork(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;

    move-result-object v2

    if-nez v2, :cond_31

    .line 2478
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Invalid network id "

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2479
    monitor-exit v1

    return v3

    .line 2481
    :cond_31
    new-instance v4, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v4, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_4f
    .catchall {:try_start_5 .. :try_end_4f} :catchall_10

    .line 2484
    :try_start_4f
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 2485
    const-string v0, "\\s+"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_62
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 2486
    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_62

    :catch_76
    move-exception p0

    goto :goto_82

    :catch_78
    move-exception p1

    goto :goto_9a

    .line 2488
    :cond_7a
    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pNetwork;->setClientList(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v4, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_81
    .catch Landroid/os/RemoteException; {:try_start_4f .. :try_end_81} :catch_78
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4f .. :try_end_81} :catch_76
    .catchall {:try_start_4f .. :try_end_81} :catchall_10

    goto :goto_b3

    .line 2493
    :goto_82
    :try_start_82
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal argument "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2494
    monitor-exit v1

    return v3

    .line 2490
    :goto_9a
    const-string p2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ISupplicantP2pIface exception: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2491
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2496
    :goto_b3
    invoke-virtual {v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v1

    return p0

    .line 2497
    :goto_b9
    monitor-exit v1
    :try_end_ba
    .catchall {:try_start_82 .. :try_end_ba} :catchall_10

    throw p0
.end method

.method public setGroupIdle(Ljava/lang/String;I)Z
    .registers 9

    .line 906
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "setGroupIdle("

    const-string v2, "Invalid group timeout value "

    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 907
    :try_start_9
    const-string v4, "setGroupIdle"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_16

    monitor-exit v3

    return v5

    :catchall_14
    move-exception p0

    goto :goto_6e

    :cond_16
    if-gez p2, :cond_2b

    .line 910
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 911
    monitor-exit v3

    return v5

    .line 914
    :cond_2b
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_49
    .catchall {:try_start_9 .. :try_end_49} :catchall_14

    .line 917
    :try_start_49
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v1, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->setGroupIdle(Ljava/lang/String;I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_52
    .catch Landroid/os/RemoteException; {:try_start_49 .. :try_end_52} :catch_53
    .catchall {:try_start_49 .. :try_end_52} :catchall_14

    goto :goto_68

    :catch_53
    move-exception p1

    .line 919
    :try_start_54
    const-string p2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 920
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 922
    :goto_68
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v3

    return p0

    .line 923
    :goto_6e
    monitor-exit v3
    :try_end_6f
    .catchall {:try_start_54 .. :try_end_6f} :catchall_14

    throw p0
.end method

.method public setListenChannel(I)Z
    .registers 8

    .line 1539
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, ", 81)"

    const-string v2, "setListenChannel("

    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1540
    :try_start_9
    const-string v4, "setListenChannel"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_16

    monitor-exit v3

    return v5

    :catchall_14
    move-exception p0

    goto :goto_61

    :cond_16
    const/4 v4, 0x1

    if-nez p1, :cond_1b

    .line 1543
    monitor-exit v3

    return v4

    :cond_1b
    if-eq p1, v4, :cond_26

    const/4 v4, 0x6

    if-eq p1, v4, :cond_26

    const/16 v4, 0xb

    if-eq p1, v4, :cond_26

    .line 1547
    monitor-exit v3

    return v5

    .line 1550
    :cond_26
    new-instance v4, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_3a
    .catchall {:try_start_9 .. :try_end_3a} :catchall_14

    .line 1553
    :try_start_3a
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    const/16 v2, 0x51

    invoke-interface {v1, p1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->setListenChannel(II)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v4, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_45
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_45} :catch_46
    .catchall {:try_start_3a .. :try_end_45} :catchall_14

    goto :goto_5b

    :catch_46
    move-exception p1

    .line 1556
    :try_start_47
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1557
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1559
    :goto_5b
    invoke-virtual {v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v3

    return p0

    .line 1560
    :goto_61
    monitor-exit v3
    :try_end_62
    .catchall {:try_start_47 .. :try_end_62} :catchall_14

    throw p0
.end method

.method public setLogLevel(ZZ)Z
    .registers 6

    .line 168
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_7

    const/4 v1, 0x2

    goto :goto_8

    :cond_7
    const/4 v1, 0x3

    :goto_8
    const/4 v2, 0x0

    if-eqz p1, :cond_f

    if-eqz p2, :cond_f

    const/4 p1, 0x1

    goto :goto_10

    :cond_f
    move p1, v2

    .line 172
    :goto_10
    :try_start_10
    invoke-direct {p0, v1, v2, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->setDebugParams(IZZ)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_16
    move-exception p0

    .line 174
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_10 .. :try_end_18} :catchall_16

    throw p0
.end method

.method public setMacRandomization(Z)Z
    .registers 8

    .line 2562
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "setMacRandomization("

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2563
    :try_start_7
    const-string v3, "setMacRandomization"

    .line 2564
    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getSupplicantP2pIfaceAndLogFailureV1_2(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantP2pIface;

    move-result-object v3

    if-nez v3, :cond_14

    const/4 p0, 0x0

    .line 2565
    monitor-exit v2

    return p0

    :catchall_12
    move-exception p0

    goto :goto_4d

    .line 2567
    :cond_14
    new-instance v4, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_7 .. :try_end_2a} :catchall_12

    .line 2570
    :try_start_2a
    invoke-interface {v3, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantP2pIface;->setMacRandomization(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v4, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_31} :catch_32
    .catchall {:try_start_2a .. :try_end_31} :catchall_12

    goto :goto_47

    :catch_32
    move-exception p1

    .line 2572
    :try_start_33
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2573
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2576
    :goto_47
    invoke-virtual {v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v2

    return p0

    .line 2577
    :goto_4d
    monitor-exit v2
    :try_end_4e
    .catchall {:try_start_33 .. :try_end_4e} :catchall_12

    throw p0
.end method

.method public setMiracastMode(I)Z
    .registers 8

    .line 1862
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "setMiracastMode("

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1863
    :try_start_7
    const-string v3, "setMiracastMode"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_14

    monitor-exit v2

    return v4

    :catchall_12
    move-exception p0

    goto :goto_57

    :cond_14
    const/4 v3, 0x1

    if-eq p1, v3, :cond_1b

    const/4 v3, 0x2

    if-eq p1, v3, :cond_1b

    goto :goto_1c

    :cond_1b
    move v4, v3

    .line 1876
    :goto_1c
    new-instance v3, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_32
    .catchall {:try_start_7 .. :try_end_32} :catchall_12

    .line 1879
    :try_start_32
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {p1, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->setMiracastMode(B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_3b} :catch_3c
    .catchall {:try_start_32 .. :try_end_3b} :catchall_12

    goto :goto_51

    :catch_3c
    move-exception p1

    .line 1881
    :try_start_3d
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1882
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1885
    :goto_51
    invoke-virtual {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v2

    return p0

    .line 1886
    :goto_57
    monitor-exit v2
    :try_end_58
    .catchall {:try_start_3d .. :try_end_58} :catchall_12

    throw p0
.end method

.method public setOperatingChannel(ILjava/util/List;)Z
    .registers 7

    .line 1573
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1574
    :try_start_3
    const-string v1, "setOperatingChannel"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_11

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto/16 :goto_c5

    :cond_11
    if-nez p2, :cond_15

    .line 1575
    monitor-exit v0

    return v2

    .line 1577
    :cond_15
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x1

    if-lt p1, v2, :cond_4d

    const/16 v2, 0xa5

    if-gt p1, v2, :cond_4d

    const/16 v2, 0xe

    if-gt p1, v2, :cond_28

    const/16 v2, 0x967

    goto :goto_2a

    :cond_28
    const/16 v2, 0x1388

    :goto_2a
    mul-int/lit8 p1, p1, 0x5

    add-int/2addr v2, p1

    .line 1580
    new-instance p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$FreqRange;

    invoke-direct {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$FreqRange;-><init>()V

    const/16 v3, 0x3e8

    .line 1581
    iput v3, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$FreqRange;->min:I

    add-int/lit8 v3, v2, -0x5

    .line 1582
    iput v3, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$FreqRange;->max:I

    .line 1583
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$FreqRange;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$FreqRange;-><init>()V

    add-int/lit8 v2, v2, 0x5

    .line 1584
    iput v2, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$FreqRange;->min:I

    const/16 v2, 0x1770

    .line 1585
    iput v2, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$FreqRange;->max:I

    .line 1586
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1587
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1589
    :cond_4d
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p1

    if-eqz p1, :cond_80

    .line 1590
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_57
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_80

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/CoexUnsafeChannel;

    .line 1592
    invoke-virtual {p2}, Landroid/net/wifi/CoexUnsafeChannel;->getChannel()I

    move-result v2

    invoke-virtual {p2}, Landroid/net/wifi/CoexUnsafeChannel;->getBand()I

    move-result p2

    .line 1591
    invoke-static {v2, p2}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result p2

    .line 1593
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$FreqRange;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$FreqRange;-><init>()V

    add-int/lit8 v3, p2, -0x6

    .line 1596
    iput v3, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$FreqRange;->min:I

    add-int/lit8 p2, p2, 0x4

    .line 1597
    iput p2, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$FreqRange;->max:I

    .line 1598
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_57

    .line 1601
    :cond_80
    new-instance p1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDisallowedFrequencies("

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_9b
    .catchall {:try_start_3 .. :try_end_9b} :catchall_e

    .line 1604
    :try_start_9b
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {p2, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->setDisallowedFrequencies(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_a4
    .catch Landroid/os/RemoteException; {:try_start_9b .. :try_end_a4} :catch_a5
    .catchall {:try_start_9b .. :try_end_a4} :catchall_e

    goto :goto_bf

    :catch_a5
    move-exception p2

    .line 1606
    :try_start_a6
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ISupplicantP2pIface exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1607
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1609
    :goto_bf
    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1610
    :goto_c5
    monitor-exit v0
    :try_end_c6
    .catchall {:try_start_a6 .. :try_end_c6} :catchall_e

    throw p0
.end method

.method public setPowerSave(Ljava/lang/String;Z)Z
    .registers 8

    .line 878
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "setPowerSave("

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 879
    :try_start_7
    const-string v3, "setPowerSave"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_14

    const/4 p0, 0x0

    monitor-exit v2

    return p0

    :catchall_12
    move-exception p0

    goto :goto_57

    .line 880
    :cond_14
    new-instance v3, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_32
    .catchall {:try_start_7 .. :try_end_32} :catchall_12

    .line 883
    :try_start_32
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v1, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->setPowerSave(Ljava/lang/String;Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_3b} :catch_3c
    .catchall {:try_start_32 .. :try_end_3b} :catchall_12

    goto :goto_51

    :catch_3c
    move-exception p1

    .line 885
    :try_start_3d
    const-string p2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 886
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 888
    :goto_51
    invoke-virtual {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v2

    return p0

    .line 889
    :goto_57
    monitor-exit v2
    :try_end_58
    .catchall {:try_start_3d .. :try_end_58} :catchall_12

    throw p0
.end method

.method public setSsidPostfix(Ljava/lang/String;)Z
    .registers 9

    .line 935
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "\""

    const-string v2, "setSsidPostfix("

    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 936
    :try_start_9
    const-string v4, "setSsidPostfix"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_16

    monitor-exit v3

    return v5

    :catchall_14
    move-exception p0

    goto :goto_7d

    :cond_16
    if-nez p1, :cond_21

    .line 939
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Invalid SSID postfix value (null)."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 940
    monitor-exit v3

    return v5

    .line 943
    :cond_21
    new-instance v4, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_37
    .catchall {:try_start_9 .. :try_end_37} :catchall_14

    .line 945
    :try_start_37
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 946
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->decodeSsid(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 945
    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->setSsidPostfix(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v4, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_55
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_55} :catch_58
    .catch Ljava/lang/IllegalArgumentException; {:try_start_37 .. :try_end_55} :catch_56
    .catchall {:try_start_37 .. :try_end_55} :catchall_14

    goto :goto_77

    :catch_56
    move-exception p0

    goto :goto_5a

    :catch_58
    move-exception p1

    goto :goto_63

    .line 951
    :goto_5a
    :try_start_5a
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string v0, "Could not decode SSID."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 952
    monitor-exit v3

    return v5

    .line 948
    :goto_63
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 949
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 955
    :goto_77
    invoke-virtual {v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v3

    return p0

    .line 956
    :goto_7d
    monitor-exit v3
    :try_end_7e
    .catchall {:try_start_5a .. :try_end_7e} :catchall_14

    throw p0
.end method

.method public setVendorElements(Ljava/util/Set;)Z
    .registers 2

    .line 2636
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "setVendorElements() is not supported."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public setWfdDeviceInfo(Ljava/lang/String;)Z
    .registers 8

    .line 2066
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "setWfdDeviceInfo("

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2067
    :try_start_7
    const-string v3, "setWfdDeviceInfo"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_14

    monitor-exit v2

    return v4

    :catchall_12
    move-exception p0

    goto :goto_67

    :cond_14
    if-nez p1, :cond_1f

    .line 2070
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Cannot parse null WFD info string."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2071
    monitor-exit v2
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_12

    return v4

    .line 2075
    :cond_1f
    :try_start_1f
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v3
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_23} :catch_5e
    .catchall {:try_start_1f .. :try_end_23} :catchall_12

    .line 2081
    :try_start_23
    new-instance v4, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v4, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_39
    .catchall {:try_start_23 .. :try_end_39} :catchall_12

    .line 2084
    :try_start_39
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {p1, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->setWfdDeviceInfo([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v4, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_42
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_42} :catch_43
    .catchall {:try_start_39 .. :try_end_42} :catchall_12

    goto :goto_58

    :catch_43
    move-exception p1

    .line 2086
    :try_start_44
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2087
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2090
    :goto_58
    invoke-virtual {v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v2

    return p0

    .line 2077
    :catch_5e
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Could not parse WFD Device Info string."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2078
    monitor-exit v2

    return v4

    .line 2091
    :goto_67
    monitor-exit v2
    :try_end_68
    .catchall {:try_start_44 .. :try_end_68} :catchall_12

    throw p0
.end method

.method public setWfdR2DeviceInfo(Ljava/lang/String;)Z
    .registers 9

    .line 2588
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "setWfdR2DeviceInfo("

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    const/4 v3, 0x0

    if-nez p1, :cond_15

    .line 2590
    :try_start_a
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Cannot parse null WFD info string."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2591
    monitor-exit v2
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_13

    return v3

    :catchall_13
    move-exception p0

    goto :goto_65

    .line 2595
    :cond_15
    :try_start_15
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v4
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_19} :catch_5c
    .catchall {:try_start_15 .. :try_end_19} :catchall_13

    .line 2601
    :try_start_19
    const-string v5, "setWfdR2DeviceInfo"

    .line 2602
    invoke-direct {p0, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getSupplicantP2pIfaceAndLogFailureV1_4(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIface;

    move-result-object v5

    if-nez v5, :cond_23

    .line 2603
    monitor-exit v2

    return v3

    .line 2604
    :cond_23
    new-instance v3, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultV1_4;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultV1_4;-><init>(Ljava/lang/String;)V
    :try_end_39
    .catchall {:try_start_19 .. :try_end_39} :catchall_13

    .line 2607
    :try_start_39
    invoke-interface {v5, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIface;->setWfdR2DeviceInfo([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_40} :catch_41
    .catchall {:try_start_39 .. :try_end_40} :catchall_13

    goto :goto_56

    :catch_41
    move-exception p1

    .line 2609
    :try_start_42
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2610
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2612
    :goto_56
    invoke-virtual {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v2

    return p0

    .line 2597
    :catch_5c
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Could not parse WFD R2 Device Info string."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2598
    monitor-exit v2

    return v3

    .line 2613
    :goto_65
    monitor-exit v2
    :try_end_66
    .catchall {:try_start_42 .. :try_end_66} :catchall_13

    throw p0
.end method

.method public setWpsConfigMethods(Ljava/lang/String;)Z
    .registers 7

    .line 2335
    const-string v0, "setWpsConfigMethods("

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2336
    :try_start_5
    const-string v2, "setWpsConfigMethods"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_12

    monitor-exit v1

    return v3

    :catchall_10
    move-exception p0

    goto :goto_67

    .line 2337
    :cond_12
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V

    .line 2340
    const-string v0, "\\s+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    move v0, v3

    .line 2341
    :goto_2f
    array-length v4, p1

    if-ge v3, v4, :cond_3d

    .line 2342
    aget-object v4, p1, v3

    invoke-static {v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->stringToWpsConfigMethod(Ljava/lang/String;)S

    move-result v4
    :try_end_38
    .catchall {:try_start_5 .. :try_end_38} :catchall_10

    or-int/2addr v0, v4

    int-to-short v0, v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_2f

    .line 2345
    :cond_3d
    :try_start_3d
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {p1, v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->setWpsConfigMethods(S)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_3d .. :try_end_46} :catch_47
    .catchall {:try_start_3d .. :try_end_46} :catchall_10

    goto :goto_61

    :catch_47
    move-exception p1

    .line 2347
    :try_start_48
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ISupplicantP2pIface exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2348
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2350
    :goto_61
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v1

    return p0

    .line 2351
    :goto_67
    monitor-exit v1
    :try_end_68
    .catchall {:try_start_48 .. :try_end_68} :catchall_10

    throw p0
.end method

.method public setWpsDeviceName(Ljava/lang/String;)Z
    .registers 7

    .line 2271
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "setWpsDeviceName("

    const/4 v2, 0x0

    if-nez p1, :cond_8

    return v2

    .line 2274
    :cond_8
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 2275
    :try_start_b
    const-string v4, "setWpsDeviceName"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_17

    monitor-exit v3

    return v2

    :catchall_15
    move-exception p0

    goto :goto_52

    .line 2276
    :cond_17
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_2d
    .catchall {:try_start_b .. :try_end_2d} :catchall_15

    .line 2279
    :try_start_2d
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->setWpsDeviceName(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_36
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_36} :catch_37
    .catchall {:try_start_2d .. :try_end_36} :catchall_15

    goto :goto_4c

    :catch_37
    move-exception p1

    .line 2281
    :try_start_38
    const-string v1, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2282
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2284
    :goto_4c
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v3

    return p0

    .line 2285
    :goto_52
    monitor-exit v3
    :try_end_53
    .catchall {:try_start_38 .. :try_end_53} :catchall_15

    throw p0
.end method

.method public setWpsDeviceType(Ljava/lang/String;)Z
    .registers 11

    .line 2296
    const-string v0, "Malformed WPS device type "

    const-string v1, "ISupplicantP2pIface exception: "

    const-string v2, "setWpsDeviceType("

    const/4 v3, 0x0

    :try_start_7
    sget-object v4, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->WPS_DEVICE_TYPE_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v4, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 2297
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_9b

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v5

    const/4 v6, 0x3

    if-eq v5, v6, :cond_1c

    goto/16 :goto_9b

    :cond_1c
    const/4 v0, 0x1

    .line 2301
    invoke-virtual {v4, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result v0

    const/4 v5, 0x2

    .line 2302
    invoke-virtual {v4, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v5

    .line 2303
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result v4

    const/16 v6, 0x8

    .line 2305
    new-array v6, v6, [B

    .line 2306
    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v7

    sget-object v8, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 2307
    invoke-virtual {v7, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2308
    invoke-virtual {v7, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 2309
    invoke-virtual {v7, v4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2310
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_50
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_50} :catch_99

    .line 2311
    :try_start_50
    const-string v4, "setWpsDeviceType"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_5c

    monitor-exit v0

    return v3

    :catchall_5a
    move-exception p0

    goto :goto_97

    .line 2312
    :cond_5c
    new-instance v4, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_72
    .catchall {:try_start_50 .. :try_end_72} :catchall_5a

    .line 2315
    :try_start_72
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v2, v6}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->setWpsDeviceType([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_7b
    .catch Landroid/os/RemoteException; {:try_start_72 .. :try_end_7b} :catch_7c
    .catchall {:try_start_72 .. :try_end_7b} :catchall_5a

    goto :goto_91

    :catch_7c
    move-exception v2

    .line 2317
    :try_start_7d
    const-string v5, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2318
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2320
    :goto_91
    invoke-virtual {v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2321
    :goto_97
    monitor-exit v0
    :try_end_98
    .catchall {:try_start_7d .. :try_end_98} :catchall_5a

    :try_start_98
    throw p0

    :catch_99
    move-exception p0

    goto :goto_ad

    .line 2298
    :cond_9b
    :goto_9b
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ac
    .catch Ljava/lang/IllegalArgumentException; {:try_start_98 .. :try_end_ac} :catch_99

    return v3

    .line 2323
    :goto_ad
    const-string v0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal argument "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v3
.end method

.method public setupIface(Ljava/lang/String;I)Z
    .registers 5

    .line 303
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p2

    .line 304
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    monitor-exit p2

    return v1

    :catchall_a
    move-exception p0

    goto :goto_72

    .line 306
    :cond_c
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->isV1_1()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 307
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->addIfaceV1_1(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;

    move-result-object v0

    goto :goto_1b

    .line 309
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getIfaceV1_0(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;

    move-result-object v0

    :goto_1b
    if-nez v0, :cond_26

    .line 312
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "initSupplicantP2pIface got null iface"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    monitor-exit p2

    return v1

    .line 315
    :cond_26
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getP2pIfaceMockable(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    .line 316
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->linkToSupplicantP2pIfaceDeath()Z

    move-result v0

    if-nez v0, :cond_34

    .line 317
    monitor-exit p2

    return v1

    .line 319
    :cond_34
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    if-eqz v0, :cond_6f

    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    if-eqz v0, :cond_6f

    .line 320
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->getP2pIfaceMockableV1_4()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIface;

    move-result-object v0

    if-eqz v0, :cond_59

    .line 321
    new-instance v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallbackV1_4;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallbackV1_4;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;Ljava/lang/String;)V

    .line 323
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->registerCallbackV1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantP2pIfaceCallback;)Z

    move-result p1

    if-nez p1, :cond_56

    .line 324
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Callback registration failed. Initialization incomplete."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    monitor-exit p2

    return v1

    .line 327
    :cond_56
    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;

    goto :goto_6f

    .line 329
    :cond_59
    new-instance v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallback;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;

    .line 330
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;)Z

    move-result p0

    if-nez p0, :cond_6f

    .line 331
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Callback registration failed. Initialization incomplete."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    monitor-exit p2

    return v1

    :cond_6f
    :goto_6f
    const/4 p0, 0x1

    .line 336
    monitor-exit p2

    return p0

    .line 337
    :goto_72
    monitor-exit p2
    :try_end_73
    .catchall {:try_start_3 .. :try_end_73} :catchall_a

    throw p0
.end method

.method public startUsdBasedServiceAdvertisement(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedLocalServiceAdvertisementConfig;I)I
    .registers 4

    .line 2692
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "startUsdBasedServiceAdvertisement() is not supported."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0
.end method

.method public startUsdBasedServiceDiscovery(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;I)I
    .registers 4

    .line 2668
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "startUsdBasedServiceDiscovery() is not supported."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0
.end method

.method public startWpsPbc(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9

    .line 1900
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "startWpsPbc("

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_24

    .line 1901
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Group name required when requesting WPS PBC. Got ("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 1904
    :cond_24
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1905
    :try_start_27
    const-string v4, "startWpsPbc"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_33

    monitor-exit v2
    :try_end_30
    .catchall {:try_start_27 .. :try_end_30} :catchall_31

    return v3

    :catchall_31
    move-exception p0

    goto :goto_84

    .line 1909
    :cond_33
    :try_start_33
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v3
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_37} :catch_7a
    .catchall {:try_start_33 .. :try_end_37} :catchall_31

    .line 1915
    :try_start_37
    new-instance v4, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v4, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_55
    .catchall {:try_start_37 .. :try_end_55} :catchall_31

    .line 1918
    :try_start_55
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {p2, p1, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->startWpsPbc(Ljava/lang/String;[B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v4, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_5e
    .catch Landroid/os/RemoteException; {:try_start_55 .. :try_end_5e} :catch_5f
    .catchall {:try_start_55 .. :try_end_5e} :catchall_31

    goto :goto_74

    :catch_5f
    move-exception p1

    .line 1920
    :try_start_60
    const-string p2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1921
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1924
    :goto_74
    invoke-virtual {v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v2

    return p0

    :catch_7a
    move-exception p0

    .line 1911
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string p2, "Could not parse BSSID."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1912
    monitor-exit v2

    return v3

    .line 1925
    :goto_84
    monitor-exit v2
    :try_end_85
    .catchall {:try_start_60 .. :try_end_85} :catchall_31

    throw p0
.end method

.method public startWpsPinDisplay(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 1971
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "startWpsPinDisplay("

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_c

    return-object v3

    .line 1972
    :cond_c
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1973
    :try_start_f
    const-string v4, "startWpsPinDisplay"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1b

    monitor-exit v2

    return-object v3

    :catchall_19
    move-exception p0

    goto :goto_7a

    :cond_1b
    if-nez p1, :cond_26

    .line 1975
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Group name required when requesting WPS KEYPAD."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1976
    monitor-exit v2
    :try_end_25
    .catchall {:try_start_f .. :try_end_25} :catchall_19

    return-object v3

    .line 1982
    :cond_26
    :try_start_26
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v3
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_2a} :catch_70
    .catchall {:try_start_26 .. :try_end_2a} :catchall_19

    .line 1988
    :try_start_2a
    new-instance v4, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v4, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_48
    .catchall {:try_start_2a .. :try_end_48} :catchall_19

    .line 1991
    :try_start_48
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    new-instance v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda4;

    invoke-direct {v1, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V

    invoke-interface {p2, p1, v3, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->startWpsPinDisplay(Ljava/lang/String;[BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$startWpsPinDisplayCallback;)V
    :try_end_52
    .catch Landroid/os/RemoteException; {:try_start_48 .. :try_end_52} :catch_53
    .catchall {:try_start_48 .. :try_end_52} :catchall_19

    goto :goto_68

    :catch_53
    move-exception p1

    .line 1997
    :try_start_54
    const-string p2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1998
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 2001
    :goto_68
    invoke-virtual {v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getResult()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    monitor-exit v2

    return-object p0

    :catch_70
    move-exception p0

    .line 1984
    const-string p1, "SupplicantP2pIfaceHalHidlImpl"

    const-string p2, "Could not parse BSSID."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1985
    monitor-exit v2

    return-object v3

    .line 2002
    :goto_7a
    monitor-exit v2
    :try_end_7b
    .catchall {:try_start_54 .. :try_end_7b} :catchall_19

    throw p0
.end method

.method public startWpsPinKeypad(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .line 1937
    const-string v0, "ISupplicantP2pIface exception: "

    const-string v1, "startWpsPinKeypad("

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_7c

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_12

    goto :goto_7c

    .line 1938
    :cond_12
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1939
    :try_start_15
    const-string v4, "startWpsPinKeypad"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_21

    monitor-exit v2

    return v3

    :catchall_1f
    move-exception p0

    goto :goto_7a

    :cond_21
    if-nez p1, :cond_2c

    .line 1941
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "Group name required when requesting WPS KEYPAD."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1942
    monitor-exit v2

    return v3

    :cond_2c
    if-nez p2, :cond_37

    .line 1945
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "PIN required when requesting WPS KEYPAD."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1946
    monitor-exit v2

    return v3

    .line 1949
    :cond_37
    new-instance v3, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_55
    .catchall {:try_start_15 .. :try_end_55} :catchall_1f

    .line 1952
    :try_start_55
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v1, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->startWpsPinKeypad(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_5e
    .catch Landroid/os/RemoteException; {:try_start_55 .. :try_end_5e} :catch_5f
    .catchall {:try_start_55 .. :try_end_5e} :catchall_1f

    goto :goto_74

    :catch_5f
    move-exception p1

    .line 1954
    :try_start_60
    const-string p2, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1955
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 1958
    :goto_74
    invoke-virtual {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v2

    return p0

    .line 1959
    :goto_7a
    monitor-exit v2
    :try_end_7b
    .catchall {:try_start_60 .. :try_end_7b} :catchall_1f

    throw p0

    :cond_7c
    :goto_7c
    return v3
.end method

.method public stopFind()Z
    .registers 7

    .line 814
    const-string v0, "ISupplicantP2pIface exception: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 815
    :try_start_5
    const-string v2, "stopFind"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->checkSupplicantP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_12

    const/4 p0, 0x0

    monitor-exit v1

    return p0

    :catchall_10
    move-exception p0

    goto :goto_3e

    .line 816
    :cond_12
    new-instance v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    const-string v3, "stopFind()"

    invoke-direct {v2, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;-><init>(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_10

    .line 818
    :try_start_19
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    invoke-interface {v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;->stopFind()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->setResult(Ljava/lang/Object;)V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_22} :catch_23
    .catchall {:try_start_19 .. :try_end_22} :catchall_10

    goto :goto_38

    :catch_23
    move-exception v3

    .line 820
    :try_start_24
    const-string v4, "SupplicantP2pIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 821
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->supplicantServiceDiedHandler()V

    .line 823
    :goto_38
    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result p0

    monitor-exit v1

    return p0

    .line 824
    :goto_3e
    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_24 .. :try_end_3f} :catchall_10

    throw p0
.end method

.method public stopUsdBasedServiceAdvertisement(I)V
    .registers 2

    .line 2703
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "stopUsdBasedServiceAdvertisement() is not supported."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public stopUsdBasedServiceDiscovery(I)V
    .registers 2

    .line 2679
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "stopUsdBasedServiceDiscovery() is not supported."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public teardownIface(Ljava/lang/String;)Z
    .registers 4

    .line 440
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 441
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface;

    if-nez v1, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return p0

    :catchall_a
    move-exception p0

    goto :goto_1b

    .line 443
    :cond_c
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->isV1_1()Z

    move-result v1

    if-eqz v1, :cond_18

    .line 444
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->removeIfaceV1_1(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :cond_18
    const/4 p0, 0x1

    .line 446
    monitor-exit v0

    return p0

    .line 447
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_a

    throw p0
.end method

.method public validateDirInfo(Landroid/net/wifi/p2p/WifiP2pDirInfo;)I
    .registers 2

    .line 2725
    const-string p0, "SupplicantP2pIfaceHalHidlImpl"

    const-string p1, "validateDirInfo() is not supported."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0
.end method
