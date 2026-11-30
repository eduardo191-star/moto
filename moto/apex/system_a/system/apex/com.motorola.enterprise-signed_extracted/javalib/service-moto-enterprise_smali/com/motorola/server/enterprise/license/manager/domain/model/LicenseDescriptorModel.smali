.class public Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;
.super Ljava/lang/Object;
.source "LicenseDescriptorModel.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "LicenseDescriptorModel"


# instance fields
.field private final deviceId:Ljava/lang/String;

.field private final endDate:Ljava/util/Date;

.field private final featureList:Ljava/util/List;

.field private final featureSet:Ljava/util/Set;

.field private final licenseId:Ljava/lang/String;

.field private final startDate:Ljava/util/Date;

.field private final tenantFingerprints:Ljava/lang/String;

.field private final tenantPackageName:Ljava/lang/String;

.field private final valid:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Date;Ljava/util/Date;Ljava/util/Set;Ljava/util/List;Z)V
    .registers 10

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->licenseId:Ljava/lang/String;

    .line 40
    iput-object p2, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->deviceId:Ljava/lang/String;

    .line 41
    iput-object p3, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->tenantPackageName:Ljava/lang/String;

    .line 42
    iput-object p4, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->tenantFingerprints:Ljava/lang/String;

    .line 43
    iput-object p5, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->startDate:Ljava/util/Date;

    .line 44
    iput-object p6, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->endDate:Ljava/util/Date;

    .line 45
    iput-object p7, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->featureSet:Ljava/util/Set;

    .line 46
    iput-object p8, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->featureList:Ljava/util/List;

    .line 47
    iput-boolean p9, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->valid:Z

    return-void
.end method

.method public static from(Ljava/lang/String;)Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;
    .registers 13

    .line 52
    const-string v0, "features"

    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 53
    new-instance p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;

    const-string v2, "licenseId"

    .line 54
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v2, "deviceId"

    .line 55
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v2, "tenantPackageName"

    .line 56
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v2, "tenantFingerprints"

    .line 57
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v2, "startDate"

    .line 58
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->getDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    const-string v2, "endDate"

    .line 59
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->getDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v8

    .line 60
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-static {v2}, Lcom/motorola/server/enterprise/license/manager/domain/model/utils/JsonUtils;->getSet(Lorg/json/JSONArray;)Ljava/util/Set;

    move-result-object v9

    .line 61
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/license/manager/domain/model/utils/JsonUtils;->getList(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v10

    const-string v0, "valid"

    .line 62
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    move-object v2, p0

    invoke-direct/range {v2 .. v11}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Date;Ljava/util/Date;Ljava/util/Set;Ljava/util/List;Z)V
    :try_end_4f
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_4f} :catch_50

    return-object p0

    .line 64
    :catch_50
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " - Invalid license data string"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static getDate(Ljava/lang/String;)Ljava/util/Date;
    .registers 4

    .line 109
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0
    :try_end_d
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_d} :catch_e

    return-object p0

    :catch_e
    move-exception v0

    .line 111
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - Cannot parse date from string: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getEndDate()Ljava/util/Date;
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->endDate:Ljava/util/Date;

    return-object p0
.end method

.method public getFeatureSet()Ljava/util/Set;
    .registers 1

    .line 98
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->featureSet:Ljava/util/Set;

    if-eqz p0, :cond_5

    goto :goto_a

    :cond_5
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    :goto_a
    return-object p0
.end method

.method public getLicenseId()Ljava/lang/String;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->licenseId:Ljava/lang/String;

    return-object p0
.end method

.method public getStartDate()Ljava/util/Date;
    .registers 1

    .line 86
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->startDate:Ljava/util/Date;

    return-object p0
.end method

.method public getTenantFingerprints()Ljava/lang/String;
    .registers 1

    .line 82
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->tenantFingerprints:Ljava/lang/String;

    return-object p0
.end method

.method public getTenantPackageName()Ljava/lang/String;
    .registers 1

    .line 78
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->tenantPackageName:Ljava/lang/String;

    return-object p0
.end method
