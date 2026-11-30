.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;
.super Ljava/lang/Object;
.source "ISupplicantStaNetwork.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 4922
    const-string v2, "android$hardware$wifi$supplicant$ISupplicantStaNetwork"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract disable()V
.end method

.method public abstract disableEht()V
.end method

.method public abstract enable(Z)V
.end method

.method public abstract enableSuiteBEapOpenSslCiphers()V
.end method

.method public abstract enableTlsSuiteBEapPhase1Param(Z)V
.end method

.method public abstract getBssid()[B
.end method

.method public abstract getEapAltSubjectMatch()Ljava/lang/String;
.end method

.method public abstract getEapAnonymousIdentity()[B
.end method

.method public abstract getEapCACert()Ljava/lang/String;
.end method

.method public abstract getEapCAPath()Ljava/lang/String;
.end method

.method public abstract getEapClientCert()Ljava/lang/String;
.end method

.method public abstract getEapDomainSuffixMatch()Ljava/lang/String;
.end method

.method public abstract getEapEngine()Z
.end method

.method public abstract getEapEngineId()Ljava/lang/String;
.end method

.method public abstract getEapIdentity()[B
.end method

.method public abstract getEapMethod()I
.end method

.method public abstract getEapPassword()[B
.end method

.method public abstract getEapPhase2Method()I
.end method

.method public abstract getEapPrivateKeyId()Ljava/lang/String;
.end method

.method public abstract getEapSubjectMatch()Ljava/lang/String;
.end method

.method public abstract getId()I
.end method

.method public abstract getIdStr()Ljava/lang/String;
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract getKeyMgmt()I
.end method

.method public abstract getOcsp()I
.end method

.method public abstract getPsk()[B
.end method

.method public abstract getPskPassphrase()Ljava/lang/String;
.end method

.method public abstract getRequirePmf()Z
.end method

.method public abstract getScanSsid()Z
.end method

.method public abstract getSsid()[B
.end method

.method public abstract getWapiCertSuite()Ljava/lang/String;
.end method

.method public abstract getWepKey(I)[B
.end method

.method public abstract getWepTxKeyIdx()I
.end method

.method public abstract registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;)V
.end method

.method public abstract select()V
.end method

.method public abstract sendNetworkEapIdentityResponse([B[B)V
.end method

.method public abstract sendNetworkEapSimGsmAuthFailure()V
.end method

.method public abstract sendNetworkEapSimGsmAuthResponse([Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;)V
.end method

.method public abstract sendNetworkEapSimUmtsAuthFailure()V
.end method

.method public abstract sendNetworkEapSimUmtsAuthResponse(Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;)V
.end method

.method public abstract sendNetworkEapSimUmtsAutsResponse([B)V
.end method

.method public abstract setAuthAlg(I)V
.end method

.method public abstract setBssid([B)V
.end method

.method public abstract setDppKeys(Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;)V
.end method

.method public abstract setEapAltSubjectMatch(Ljava/lang/String;)V
.end method

.method public abstract setEapAnonymousIdentity([B)V
.end method

.method public abstract setEapCACert(Ljava/lang/String;)V
.end method

.method public abstract setEapCAPath(Ljava/lang/String;)V
.end method

.method public abstract setEapClientCert(Ljava/lang/String;)V
.end method

.method public abstract setEapDomainSuffixMatch(Ljava/lang/String;)V
.end method

.method public abstract setEapEngine(Z)V
.end method

.method public abstract setEapEngineID(Ljava/lang/String;)V
.end method

.method public abstract setEapErp(Z)V
.end method

.method public abstract setEapIdentity([B)V
.end method

.method public abstract setEapMethod(I)V
.end method

.method public abstract setEapPassword([B)V
.end method

.method public abstract setEapPhase2Method(I)V
.end method

.method public abstract setEapPrivateKeyId(Ljava/lang/String;)V
.end method

.method public abstract setEapSubjectMatch(Ljava/lang/String;)V
.end method

.method public abstract setGroupCipher(I)V
.end method

.method public abstract setGroupMgmtCipher(I)V
.end method

.method public abstract setIdStr(Ljava/lang/String;)V
.end method

.method public abstract setKeyMgmt(I)V
.end method

.method public abstract setMinimumTlsVersionEapPhase1Param(I)V
.end method

.method public abstract setOcsp(I)V
.end method

.method public abstract setPairwiseCipher(I)V
.end method

.method public abstract setPmkCache([B)V
.end method

.method public abstract setProactiveKeyCaching(Z)V
.end method

.method public abstract setProto(I)V
.end method

.method public abstract setPsk([B)V
.end method

.method public abstract setPskPassphrase(Ljava/lang/String;)V
.end method

.method public abstract setRequirePmf(Z)V
.end method

.method public abstract setRoamingConsortiumSelection([B)V
.end method

.method public abstract setSaeH2eMode(B)V
.end method

.method public abstract setSaePassword(Ljava/lang/String;)V
.end method

.method public abstract setScanSsid(Z)V
.end method

.method public abstract setSsid([B)V
.end method

.method public abstract setStrictConservativePeerMode(Z)V
.end method

.method public abstract setUpdateIdentifier(I)V
.end method

.method public abstract setVendorData([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)V
.end method

.method public abstract setWapiCertSuite(Ljava/lang/String;)V
.end method

.method public abstract setWepKey(I[B)V
.end method

.method public abstract setWepTxKeyIdx(I)V
.end method
