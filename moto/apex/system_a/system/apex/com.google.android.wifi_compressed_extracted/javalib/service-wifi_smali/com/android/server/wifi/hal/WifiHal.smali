.class public Lcom/android/server/wifi/hal/WifiHal;
.super Ljava/lang/Object;
.source "WifiHal.java"


# instance fields
.field private mWifiHal:Lcom/android/server/wifi/hal/IWifiHal;


# direct methods
.method public static synthetic $r8$lambda$9MjJM4LWzjx0JTZmIMGKN0HP8Sc(Lcom/android/server/wifi/hal/WifiHal;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHal;->lambda$isSupported$4()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$As1ZbOfrkpaLsjhS8k60FnfBgts(Lcom/android/server/wifi/hal/WifiHal;Lcom/android/server/wifi/hal/WifiHal$Callback;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiHal;->lambda$registerEventCallback$2(Lcom/android/server/wifi/hal/WifiHal$Callback;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$PVdE-EwmhrsVl4tbPGVo-kPO3hU(Lcom/android/server/wifi/hal/WifiHal;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHal;->lambda$isInitializationComplete$3()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WVSPFvB8eHs7vz43k-AGmLYqS5I(Lcom/android/server/wifi/hal/WifiHal;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHal;->lambda$getChipIds$1()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$a7hPSWEn3Dc1412HSRawxMQRW20(Lcom/android/server/wifi/hal/WifiHal;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHal;->lambda$isStarted$6()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$awj_n_-LYmgWO2r5Yyom7GuCvGM(Lcom/android/server/wifi/hal/WifiHal;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHal;->lambda$start$5()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$desJ9qsCTt44jQUH78fz17Gfhx0(Lcom/android/server/wifi/hal/WifiHal;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHal;->lambda$stop$7()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rfUKcvqrQEsZpFnDesxFwjByIq0(Lcom/android/server/wifi/hal/WifiHal;I)Lcom/android/server/wifi/hal/WifiChip;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiHal;->lambda$getChip$0(I)Lcom/android/server/wifi/hal/WifiChip;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 3

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiHal;->createWifiHalMockable(Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)Lcom/android/server/wifi/hal/IWifiHal;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHal;->mWifiHal:Lcom/android/server/wifi/hal/IWifiHal;

    return-void
.end method

.method private synthetic lambda$getChip$0(I)Lcom/android/server/wifi/hal/WifiChip;
    .registers 2

    .line 168
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHal;->mWifiHal:Lcom/android/server/wifi/hal/IWifiHal;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiHal;->getChip(I)Lcom/android/server/wifi/hal/WifiChip;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getChipIds$1()Ljava/util/List;
    .registers 1

    .line 177
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHal;->mWifiHal:Lcom/android/server/wifi/hal/IWifiHal;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiHal;->getChipIds()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isInitializationComplete$3()Ljava/lang/Boolean;
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHal;->mWifiHal:Lcom/android/server/wifi/hal/IWifiHal;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiHal;->isInitializationComplete()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isStarted$6()Ljava/lang/Boolean;
    .registers 1

    .line 226
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHal;->mWifiHal:Lcom/android/server/wifi/hal/IWifiHal;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiHal;->isStarted()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isSupported$4()Ljava/lang/Boolean;
    .registers 1

    .line 210
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHal;->mWifiHal:Lcom/android/server/wifi/hal/IWifiHal;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiHal;->isSupported()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$registerEventCallback$2(Lcom/android/server/wifi/hal/WifiHal$Callback;)Ljava/lang/Boolean;
    .registers 2

    .line 185
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHal;->mWifiHal:Lcom/android/server/wifi/hal/IWifiHal;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiHal;->registerEventCallback(Lcom/android/server/wifi/hal/WifiHal$Callback;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$start$5()Ljava/lang/Integer;
    .registers 1

    .line 218
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHal;->mWifiHal:Lcom/android/server/wifi/hal/IWifiHal;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiHal;->start()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stop$7()Ljava/lang/Boolean;
    .registers 1

    .line 234
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHal;->mWifiHal:Lcom/android/server/wifi/hal/IWifiHal;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiHal;->stop()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 4

    .line 155
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHal;->mWifiHal:Lcom/android/server/wifi/hal/IWifiHal;

    if-nez p0, :cond_1d

    .line 156
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Cannot call "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifiHal is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiHal"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 159
    :cond_1d
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected createWifiHalMockable(Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)Lcom/android/server/wifi/hal/IWifiHal;
    .registers 3

    .line 144
    invoke-static {}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->serviceDeclared()Z

    move-result p0

    if-eqz p0, :cond_c

    .line 145
    new-instance p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;-><init>(Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V

    return-object p0

    .line 146
    :cond_c
    invoke-static {}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->serviceDeclared()Z

    move-result p0

    if-eqz p0, :cond_18

    .line 147
    new-instance p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;-><init>(Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V

    return-object p0

    .line 149
    :cond_18
    const-string p0, "WifiHal"

    const-string p1, "No HIDL or AIDL service available for the Wifi Vendor HAL."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getChip(I)Lcom/android/server/wifi/hal/WifiChip;
    .registers 4

    .line 167
    new-instance v0, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/hal/WifiHal;I)V

    const-string p1, "getChip"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/wifi/hal/WifiHal;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiChip;

    return-object p0
.end method

.method public getChipIds()Ljava/util/List;
    .registers 4

    .line 176
    new-instance v0, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/hal/WifiHal;)V

    const-string v1, "getChipIds"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiHal;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public initialize(Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;)V
    .registers 2

    .line 192
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHal;->mWifiHal:Lcom/android/server/wifi/hal/IWifiHal;

    if-eqz p0, :cond_7

    .line 193
    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiHal;->initialize(Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;)V

    :cond_7
    return-void
.end method

.method public invalidate()V
    .registers 1

    .line 241
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHal;->mWifiHal:Lcom/android/server/wifi/hal/IWifiHal;

    if-eqz p0, :cond_7

    .line 242
    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiHal;->invalidate()V

    :cond_7
    return-void
.end method

.method public isInitializationComplete()Z
    .registers 4

    .line 201
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hal/WifiHal;)V

    const-string v2, "isInitializationComplete"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiHal;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public isStarted()Z
    .registers 4

    .line 225
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hal/WifiHal;)V

    const-string v2, "isStarted"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiHal;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public isSupported()Z
    .registers 4

    .line 209
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/hal/WifiHal;)V

    const-string v2, "isSupported"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiHal;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public registerEventCallback(Lcom/android/server/wifi/hal/WifiHal$Callback;)Z
    .registers 4

    .line 184
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hal/WifiHal;Lcom/android/server/wifi/hal/WifiHal$Callback;)V

    const-string p1, "registerEventCallback"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiHal;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public start()I
    .registers 4

    const/16 v0, 0x9

    .line 217
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/hal/WifiHal;)V

    const-string v2, "start"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiHal;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public stop()Z
    .registers 4

    .line 233
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiHal$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hal/WifiHal;)V

    const-string v2, "stop"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiHal;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
