.class Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$NonStandardCertCallback;
.super Lcom/android/wifi/x/android/hardware/wifi/supplicant/INonStandardCertCallback$Stub;
.source "SupplicantStaIfaceHalAidlBase.java"


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;)V
    .registers 2

    .line 3991
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/INonStandardCertCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$NonStandardCertCallback;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;)V

    return-void
.end method


# virtual methods
.method public getBlob(Ljava/lang/String;)[B
    .registers 3

    .line 3995
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p0

    const-string v0, "SupplicantStaIfaceHalAidlBase"

    if-eqz p0, :cond_12

    .line 3996
    const-string p0, "Non-standard certificate requested"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3997
    invoke-static {p1}, Landroid/net/wifi/WifiKeystore;->get(Ljava/lang/String;)[B

    move-result-object p0

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    if-eqz p0, :cond_16

    return-object p0

    .line 4002
    :cond_16
    const-string p0, "Unable to retrieve the blob"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4003
    new-instance p0, Landroid/os/ServiceSpecificException;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Landroid/os/ServiceSpecificException;-><init>(I)V

    throw p0
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 4015
    const-string p0, "b6b6f91847316363ec67aa204f584aa141692277"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x4

    return p0
.end method

.method public listAliases(Ljava/lang/String;)[Ljava/lang/String;
    .registers 3

    .line 4009
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string v0, "Alias list was requested"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4010
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p0

    if-eqz p0, :cond_12

    invoke-static {p1}, Landroid/net/wifi/WifiKeystore;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_12
    const/4 p0, 0x0

    return-object p0
.end method
