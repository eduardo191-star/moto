.class public Lcom/android/server/wifi/hal/WifiRttController;
.super Ljava/lang/Object;
.source "WifiRttController.java"


# instance fields
.field private mWifiRttController:Lcom/android/server/wifi/hal/IWifiRttController;


# direct methods
.method public static synthetic $r8$lambda$DkOwcuZm5TKOrSeQsZlv3SgBNHk(Lcom/android/server/wifi/hal/WifiRttController;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiRttController;->lambda$getRttCapabilities$2()Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Iwlfn4j_nSpTf7gU1UoxFyM6xjQ(Lcom/android/server/wifi/hal/WifiRttController;ILjava/util/ArrayList;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttController;->lambda$rangeCancel$4(ILjava/util/ArrayList;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$eO0J-lQRNwesPmziyZ15FOI_DsY(Lcom/android/server/wifi/hal/WifiRttController;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiRttController;->lambda$validate$1()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fyuUmb1sHs1B62h8s-1P9z6IbKY(Lcom/android/server/wifi/hal/WifiRttController;ILandroid/net/wifi/rtt/RangingRequest;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttController;->lambda$rangeRequest$3(ILandroid/net/wifi/rtt/RangingRequest;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kTuSzJ8T9eTtdQIHFss9AROzE8Q(Lcom/android/server/wifi/hal/WifiRttController;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiRttController;->lambda$setup$0()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smconvertAkmsToFramework(J)I
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wifi/hal/WifiRttController;->convertAkmsToFramework(J)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smconvertCiphersToFramework(J)I
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wifi/hal/WifiRttController;->convertCiphersToFramework(J)I

    move-result p0

    return p0
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;)V
    .registers 2

    .line 259
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 260
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiRttController;->createWifiRttControllerAidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;)Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttController;->mWifiRttController:Lcom/android/server/wifi/hal/IWifiRttController;

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;)V
    .registers 2

    .line 255
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 256
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiRttController;->createWifiRttControllerHidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;)Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttController;->mWifiRttController:Lcom/android/server/wifi/hal/IWifiRttController;

    return-void
.end method

.method private static convertAkmsToFramework(J)I
    .registers 8

    .line 0
    const-wide/16 v0, 0x10

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_c

    const/16 v0, 0x10

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    const-wide/16 v4, 0x80

    and-long/2addr v4, p0

    cmp-long v1, v4, v2

    if-eqz v1, :cond_16

    or-int/lit16 v0, v0, 0x80

    :cond_16
    const-wide/16 v4, 0x40

    and-long/2addr v4, p0

    cmp-long v1, v4, v2

    if-eqz v1, :cond_1f

    or-int/lit8 v0, v0, 0x40

    :cond_1f
    const-wide/16 v4, 0x4

    and-long/2addr v4, p0

    cmp-long v1, v4, v2

    if-eqz v1, :cond_28

    or-int/lit8 v0, v0, 0x4

    :cond_28
    const-wide/16 v4, 0x20

    and-long/2addr v4, p0

    cmp-long v1, v4, v2

    if-eqz v1, :cond_31

    or-int/lit8 v0, v0, 0x20

    :cond_31
    const-wide/16 v4, 0x8

    and-long/2addr v4, p0

    cmp-long v1, v4, v2

    if-eqz v1, :cond_3a

    or-int/lit8 v0, v0, 0x8

    :cond_3a
    const-wide/16 v4, 0x2

    and-long/2addr v4, p0

    cmp-long v1, v4, v2

    if-eqz v1, :cond_43

    or-int/lit8 v0, v0, 0x2

    :cond_43
    const-wide/16 v4, 0x1

    and-long/2addr p0, v4

    cmp-long p0, p0, v2

    if-eqz p0, :cond_4d

    or-int/lit8 p0, v0, 0x1

    return p0

    :cond_4d
    return v0
.end method

.method private static convertCiphersToFramework(J)I
    .registers 8

    .line 0
    const-wide/16 v0, 0x8

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_c

    const/16 v0, 0x8

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    const-wide/16 v4, 0x4

    and-long/2addr v4, p0

    cmp-long v1, v4, v2

    if-eqz v1, :cond_16

    or-int/lit8 v0, v0, 0x4

    :cond_16
    const-wide/16 v4, 0x2

    and-long/2addr v4, p0

    cmp-long v1, v4, v2

    if-eqz v1, :cond_1f

    or-int/lit8 v0, v0, 0x2

    :cond_1f
    const-wide/16 v4, 0x1

    and-long/2addr p0, v4

    cmp-long p0, p0, v2

    if-eqz p0, :cond_29

    or-int/lit8 p0, v0, 0x1

    return p0

    :cond_29
    return v0
.end method

.method public static getOptimumBurstDuration(I)I
    .registers 2

    .line 0
    const/16 v0, 0x8

    if-gt p0, v0, :cond_7

    const/16 p0, 0x9

    return p0

    :cond_7
    const/16 v0, 0x18

    if-gt p0, v0, :cond_e

    const/16 p0, 0xa

    return p0

    :cond_e
    const/16 p0, 0xb

    return p0
.end method

.method private synthetic lambda$getRttCapabilities$2()Lcom/android/server/wifi/hal/WifiRttController$Capabilities;
    .registers 1

    .line 322
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttController;->mWifiRttController:Lcom/android/server/wifi/hal/IWifiRttController;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiRttController;->getRttCapabilities()Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$rangeCancel$4(ILjava/util/ArrayList;)Ljava/lang/Boolean;
    .registers 3

    .line 338
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttController;->mWifiRttController:Lcom/android/server/wifi/hal/IWifiRttController;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiRttController;->rangeCancel(ILjava/util/List;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$rangeRequest$3(ILandroid/net/wifi/rtt/RangingRequest;)Ljava/lang/Boolean;
    .registers 3

    .line 330
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttController;->mWifiRttController:Lcom/android/server/wifi/hal/IWifiRttController;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiRttController;->rangeRequest(ILandroid/net/wifi/rtt/RangingRequest;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setup$0()Ljava/lang/Boolean;
    .registers 1

    .line 286
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttController;->mWifiRttController:Lcom/android/server/wifi/hal/IWifiRttController;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiRttController;->setup()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$validate$1()Ljava/lang/Boolean;
    .registers 1

    .line 313
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttController;->mWifiRttController:Lcom/android/server/wifi/hal/IWifiRttController;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiRttController;->validate()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 4

    .line 274
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttController;->mWifiRttController:Lcom/android/server/wifi/hal/IWifiRttController;

    if-nez p0, :cond_1d

    .line 275
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Cannot call "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifiRttController is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiRttController"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 278
    :cond_1d
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected createWifiRttControllerAidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;)Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;
    .registers 2

    .line 270
    new-instance p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;)V

    return-object p0
.end method

.method protected createWifiRttControllerHidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;)Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;
    .registers 2

    .line 265
    new-instance p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;)V

    return-object p0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 2

    .line 345
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttController;->mWifiRttController:Lcom/android/server/wifi/hal/IWifiRttController;

    if-eqz p0, :cond_7

    .line 346
    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiRttController;->dump(Ljava/io/PrintWriter;)V

    :cond_7
    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 293
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttController;->mWifiRttController:Lcom/android/server/wifi/hal/IWifiRttController;

    if-eqz p0, :cond_7

    .line 294
    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiRttController;->enableVerboseLogging(Z)V

    :cond_7
    return-void
.end method

.method public getRttCapabilities()Lcom/android/server/wifi/hal/WifiRttController$Capabilities;
    .registers 4

    .line 321
    new-instance v0, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hal/WifiRttController;)V

    const-string v1, "getRttCapabilities"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiRttController;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    return-object p0
.end method

.method public rangeCancel(ILjava/util/ArrayList;)Z
    .registers 5

    .line 337
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hal/WifiRttController;ILjava/util/ArrayList;)V

    const-string p1, "rangeCancel"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiRttController;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public rangeRequest(ILandroid/net/wifi/rtt/RangingRequest;)Z
    .registers 5

    .line 329
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/hal/WifiRttController;ILandroid/net/wifi/rtt/RangingRequest;)V

    const-string p1, "rangeRequest"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiRttController;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public registerRangingResultsCallback(Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;)V
    .registers 2

    .line 303
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttController;->mWifiRttController:Lcom/android/server/wifi/hal/IWifiRttController;

    if-eqz p0, :cond_7

    .line 304
    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiRttController;->registerRangingResultsCallback(Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;)V

    :cond_7
    return-void
.end method

.method public setup()Z
    .registers 4

    .line 285
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hal/WifiRttController;)V

    const-string v2, "setup"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiRttController;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public validate()Z
    .registers 4

    .line 312
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hal/WifiRttController;)V

    const-string v2, "validate"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiRttController;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
