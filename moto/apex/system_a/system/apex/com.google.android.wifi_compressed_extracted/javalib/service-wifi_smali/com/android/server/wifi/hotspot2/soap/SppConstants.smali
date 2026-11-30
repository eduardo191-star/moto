.class public abstract Lcom/android/server/wifi/hotspot2/soap/SppConstants;
.super Ljava/lang/Object;
.source "SppConstants.java"


# static fields
.field public static final SUPPORTED_MO_LIST:Ljava/util/List;

.field private static final sErrorEnums:Ljava/util/Map;

.field private static final sErrorStrings:Landroid/util/SparseArray;

.field private static final sStatusEnums:Ljava/util/Map;

.field private static final sStatusStrings:Landroid/util/SparseArray;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 35
    const-string v0, "urn:oma:mo:oma-dm-devinfo:1.0"

    const-string v1, "urn:oma:mo:oma-dm-devdetail:1.0"

    const-string v2, "urn:wfa:mo:hotspot2dot0-perprovidersubscription:1.0"

    const-string v3, "urn:wfa:mo-ext:hotspot2dot0-devdetail-ext:1.0"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->SUPPORTED_MO_LIST:Ljava/util/List;

    .line 63
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->sStatusStrings:Landroid/util/SparseArray;

    .line 64
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->sStatusEnums:Ljava/util/Map;

    .line 66
    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 67
    const-string v1, "Provisioning complete, request sppUpdateResponse"

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 69
    const-string v1, "Remediation complete, request sppUpdateResponse"

    const/4 v4, 0x2

    invoke-virtual {v0, v4, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 71
    const-string v1, "Update complete, request sppUpdateResponse"

    const/4 v5, 0x3

    invoke-virtual {v0, v5, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 72
    const-string v1, "Exchange complete, release TLS connection"

    const/4 v6, 0x4

    invoke-virtual {v0, v6, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 74
    const-string v1, "No update available at this time"

    const/4 v7, 0x5

    invoke-virtual {v0, v7, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 75
    const-string v1, "Error occurred"

    const/4 v8, 0x6

    invoke-virtual {v0, v8, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    move v0, v2

    .line 77
    :goto_4b
    sget-object v1, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->sStatusStrings:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v9

    if-ge v0, v9, :cond_6d

    .line 78
    sget-object v9, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->sStatusEnums:Ljava/util/Map;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v9, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_4b

    .line 82
    :cond_6d
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->sErrorStrings:Landroid/util/SparseArray;

    .line 83
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->sErrorEnums:Ljava/util/Map;

    .line 85
    const-string v1, "SPP version not supported"

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 86
    const-string v1, "One or more mandatory MOs not supported"

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 87
    const-string v1, "Credentials cannot be provisioned at this time"

    invoke-virtual {v0, v4, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 89
    const-string v1, "Remediation cannot be completed at this time"

    invoke-virtual {v0, v5, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 91
    const-string v1, "Provisioning cannot be completed at this time"

    invoke-virtual {v0, v6, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 93
    const-string v1, "Continue to use existing certificate"

    invoke-virtual {v0, v7, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 94
    const-string v1, "Cookie invalid"

    invoke-virtual {v0, v8, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v1, 0x7

    .line 95
    const-string v3, "No corresponding web-browser-connection Session ID"

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0x8

    .line 97
    const-string v3, "Permission denied"

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0x9

    .line 98
    const-string v3, "Command failed"

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0xa

    .line 99
    const-string v3, "MO addition or update failed"

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0xb

    .line 100
    const-string v3, "Device full"

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0xc

    .line 101
    const-string v3, "Bad management tree URI"

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0xd

    .line 102
    const-string v3, "Requested entity too large"

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0xe

    .line 103
    const-string v3, "Command not allowed"

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0xf

    .line 104
    const-string v3, "Command not executed due to user"

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0x10

    .line 105
    const-string v3, "Not found"

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0x11

    .line 106
    const-string v3, "Other"

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 108
    :goto_ea
    sget-object v0, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->sErrorStrings:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v2, v1, :cond_10c

    .line 109
    sget-object v1, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->sErrorEnums:Ljava/util/Map;

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_ea

    :cond_10c
    return-void
.end method

.method public static mapErrorIntToString(I)Ljava/lang/String;
    .registers 2

    .line 142
    sget-object v0, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->sErrorStrings:Landroid/util/SparseArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static mapErrorStringToInt(Ljava/lang/String;)I
    .registers 2

    .line 153
    sget-object v0, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->sErrorEnums:Ljava/util/Map;

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_10

    const/4 p0, -0x1

    return p0

    .line 154
    :cond_10
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static mapStatusIntToString(I)Ljava/lang/String;
    .registers 2

    .line 120
    sget-object v0, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->sStatusStrings:Landroid/util/SparseArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static mapStatusStringToInt(Ljava/lang/String;)I
    .registers 3

    .line 131
    sget-object v0, Lcom/android/server/wifi/hotspot2/soap/SppConstants;->sStatusEnums:Ljava/util/Map;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_12

    const/4 p0, -0x1

    return p0

    .line 132
    :cond_12
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method
