.class public Lcom/android/server/wifi/AssocRejectEventInfo;
.super Ljava/lang/Object;
.source "AssocRejectEventInfo.java"


# instance fields
.field public final bssid:Ljava/lang/String;

.field public final mboAssocDisallowedInfo:Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;

.field public final oceRssiBasedAssocRejectInfo:Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;

.field public final ssid:Ljava/lang/String;

.field public final statusCode:I

.field public final timedOut:Z


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;)V
    .registers 5

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->ssid:[B

    invoke-static {v0}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v0

    .line 88
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->bssid:[B

    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v1

    .line 89
    iput-object v0, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->ssid:Ljava/lang/String;

    .line 90
    iput-object v1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->bssid:Ljava/lang/String;

    .line 91
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->statusCode:I

    iput v0, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->statusCode:I

    .line 92
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->timedOut:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->timedOut:Z

    .line 93
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->isMboAssocDisallowedReasonCodePresent:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2e

    .line 94
    new-instance v0, Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;

    iget-byte v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->mboAssocDisallowedReason:B

    invoke-direct {v0, v2}, Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->mboAssocDisallowedInfo:Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;

    goto :goto_30

    .line 97
    :cond_2e
    iput-object v1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->mboAssocDisallowedInfo:Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;

    .line 99
    :goto_30
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->isOceRssiBasedAssocRejectAttrPresent:Z

    if-eqz v0, :cond_42

    .line 100
    new-instance v0, Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->oceRssiBasedAssocRejectData:Lcom/android/wifi/x/android/hardware/wifi/supplicant/OceRssiBasedAssocRejectAttr;

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/OceRssiBasedAssocRejectAttr;->deltaRssi:I

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/OceRssiBasedAssocRejectAttr;->retryDelayS:I

    invoke-direct {v0, v1, p1}, Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;-><init>(II)V

    iput-object v0, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->oceRssiBasedAssocRejectInfo:Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;

    return-void

    .line 105
    :cond_42
    iput-object v1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->oceRssiBasedAssocRejectInfo:Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;)V
    .registers 5

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->ssid:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v0

    invoke-static {v0}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v0

    .line 63
    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v0

    .line 64
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->bssid:[B

    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v1

    .line 65
    iput-object v0, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->ssid:Ljava/lang/String;

    .line 66
    iput-object v1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->bssid:Ljava/lang/String;

    .line 67
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->statusCode:I

    iput v0, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->statusCode:I

    .line 68
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->timedOut:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->timedOut:Z

    .line 69
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->isMboAssocDisallowedReasonCodePresent:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_32

    .line 70
    new-instance v0, Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;

    iget-byte v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->mboAssocDisallowedReason:B

    invoke-direct {v0, v2}, Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->mboAssocDisallowedInfo:Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;

    goto :goto_34

    .line 73
    :cond_32
    iput-object v1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->mboAssocDisallowedInfo:Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;

    .line 75
    :goto_34
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->isOceRssiBasedAssocRejectAttrPresent:Z

    if-eqz v0, :cond_46

    .line 76
    new-instance v0, Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->oceRssiBasedAssocRejectData:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$OceRssiBasedAssocRejectAttr;

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$OceRssiBasedAssocRejectAttr;->deltaRssi:I

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$OceRssiBasedAssocRejectAttr;->retryDelayS:I

    invoke-direct {v0, v1, p1}, Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;-><init>(II)V

    iput-object v0, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->oceRssiBasedAssocRejectInfo:Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;

    return-void

    .line 81
    :cond_46
    iput-object v1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->oceRssiBasedAssocRejectInfo:Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IZ)V
    .registers 6

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const-string v0, "AssocRejectEventInfo"

    if-nez p1, :cond_11

    .line 43
    const-string p1, "Null SSID provided"

    invoke-static {v0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    const-string p1, "<unknown ssid>"

    iput-object p1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->ssid:Ljava/lang/String;

    goto :goto_13

    .line 46
    :cond_11
    iput-object p1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->ssid:Ljava/lang/String;

    :goto_13
    if-nez p2, :cond_23

    .line 49
    const-string p1, "Null BSSID provided"

    invoke-static {v0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    sget-object p1, Landroid/net/wifi/WifiManager;->ALL_ZEROS_MAC_ADDRESS:Landroid/net/MacAddress;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->bssid:Ljava/lang/String;

    goto :goto_25

    .line 52
    :cond_23
    iput-object p2, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->bssid:Ljava/lang/String;

    .line 54
    :goto_25
    iput p3, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->statusCode:I

    .line 55
    iput-boolean p4, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->timedOut:Z

    const/4 p1, 0x0

    .line 56
    iput-object p1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->oceRssiBasedAssocRejectInfo:Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;

    .line 57
    iput-object p1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->mboAssocDisallowedInfo:Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 111
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, " ssid: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 112
    iget-object v1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->ssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 113
    const-string v1, " bssid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->bssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 114
    const-string v1, " statusCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->statusCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 115
    const-string v1, " timedOut: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-boolean v1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->timedOut:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    .line 116
    const-string v1, " oceRssiBasedAssocRejectInfo: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->oceRssiBasedAssocRejectInfo:Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 117
    const-string v1, " mboAssocDisallowedInfo: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p0, p0, Lcom/android/server/wifi/AssocRejectEventInfo;->mboAssocDisallowedInfo:Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 119
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
