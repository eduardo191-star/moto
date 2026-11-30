.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;
.super Ljava/lang/Object;
.source "ISupplicantP2pIface.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 4328
    const-string v2, "android$hardware$wifi$supplicant$ISupplicantP2pIface"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract addBonjourService([B[B)V
.end method

.method public abstract addGroup(ZI)V
.end method

.method public abstract addGroupWithConfig([BLjava/lang/String;ZI[BZ)V
.end method

.method public abstract addGroupWithConfigurationParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;)V
.end method

.method public abstract addUpnpService(ILjava/lang/String;)V
.end method

.method public abstract cancelConnect()V
.end method

.method public abstract cancelServiceDiscovery(J)V
.end method

.method public abstract configureEapolIpAddressAllocationParams(IIII)V
.end method

.method public abstract configureExtListen(II)V
.end method

.method public abstract configureExtListenWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pExtListenInfo;)V
.end method

.method public abstract connect([BILjava/lang/String;ZZI)Ljava/lang/String;
.end method

.method public abstract connectWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;)Ljava/lang/String;
.end method

.method public abstract createGroupOwner(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pCreateGroupOwnerInfo;)V
.end method

.method public abstract createNfcHandoverRequestMessage()[B
.end method

.method public abstract createNfcHandoverSelectMessage()[B
.end method

.method public abstract enableWfd(Z)V
.end method

.method public abstract find(I)V
.end method

.method public abstract findOnSocialChannels(I)V
.end method

.method public abstract findOnSpecificFrequency(II)V
.end method

.method public abstract findWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDiscoveryInfo;)V
.end method

.method public abstract flush()V
.end method

.method public abstract flushServices()V
.end method

.method public abstract getDeviceAddress()[B
.end method

.method public abstract getDirInfo()Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;
.end method

.method public abstract getFeatureSet()J
.end method

.method public abstract getGroupCapability([B)I
.end method

.method public abstract getNetwork(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;
.end method

.method public abstract getSsid([B)[B
.end method

.method public abstract invite(Ljava/lang/String;[B[B)V
.end method

.method public abstract listNetworks()[I
.end method

.method public abstract provisionDiscovery([BI)V
.end method

.method public abstract provisionDiscoveryWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;)V
.end method

.method public abstract registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;)V
.end method

.method public abstract reinvoke(I[B)V
.end method

.method public abstract reinvokePersistentGroup(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;)V
.end method

.method public abstract reject([B)V
.end method

.method public abstract removeBonjourService([B)V
.end method

.method public abstract removeClient([BZ)V
.end method

.method public abstract removeGroup(Ljava/lang/String;)V
.end method

.method public abstract removeNetwork(I)V
.end method

.method public abstract removeUpnpService(ILjava/lang/String;)V
.end method

.method public abstract reportNfcHandoverInitiation([B)V
.end method

.method public abstract reportNfcHandoverResponse([B)V
.end method

.method public abstract requestServiceDiscovery([B[B)J
.end method

.method public abstract saveConfig()V
.end method

.method public abstract setDisallowedFrequencies([Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;)V
.end method

.method public abstract setGroupIdle(Ljava/lang/String;I)V
.end method

.method public abstract setListenChannel(II)V
.end method

.method public abstract setMacRandomization(Z)V
.end method

.method public abstract setMiracastMode(B)V
.end method

.method public abstract setPowerSave(Ljava/lang/String;Z)V
.end method

.method public abstract setSsidPostfix([B)V
.end method

.method public abstract setVendorElements(I[B)V
.end method

.method public abstract setWfdDeviceInfo([B)V
.end method

.method public abstract setWfdR2DeviceInfo([B)V
.end method

.method public abstract setWpsConfigMethods(I)V
.end method

.method public abstract setWpsDeviceName(Ljava/lang/String;)V
.end method

.method public abstract setWpsDeviceType([B)V
.end method

.method public abstract startUsdBasedServiceAdvertisement(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceAdvertisementConfig;)I
.end method

.method public abstract startUsdBasedServiceDiscovery(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryConfig;)I
.end method

.method public abstract startWpsPbc(Ljava/lang/String;[B)V
.end method

.method public abstract startWpsPinDisplay(Ljava/lang/String;[B)Ljava/lang/String;
.end method

.method public abstract startWpsPinKeypad(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract stopFind()V
.end method

.method public abstract stopUsdBasedServiceAdvertisement(I)V
.end method

.method public abstract stopUsdBasedServiceDiscovery(I)V
.end method

.method public abstract validateDirInfo(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;)I
.end method
