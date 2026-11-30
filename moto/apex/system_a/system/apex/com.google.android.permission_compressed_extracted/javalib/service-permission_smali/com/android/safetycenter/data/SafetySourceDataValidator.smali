.class final Lcom/android/safetycenter/data/SafetySourceDataValidator;
.super Ljava/lang/Object;
.source "SafetySourceDataValidator.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mPackageManager:Landroid/content/pm/PackageManager;

.field private final mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/safetycenter/SafetyCenterConfigReader;)V
    .registers 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetySourceDataValidator;->mContext:Landroid/content/Context;

    .line 59
    iput-object p2, p0, Lcom/android/safetycenter/data/SafetySourceDataValidator;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    .line 60
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/safetycenter/data/SafetySourceDataValidator;->mPackageManager:Landroid/content/pm/PackageManager;

    return-void
.end method

.method private checkCerts(Ljava/lang/String;Ljava/util/Set;)Z
    .registers 9

    .line 227
    const-string v0, "SafetySourceDataValidat"

    .line 228
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :cond_7
    :goto_7
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_64

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 230
    :try_start_13
    new-instance v3, Landroid/content/pm/Signature;

    invoke-direct {v3, v2}, Landroid/content/pm/Signature;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v3

    .line 231
    iget-object v4, p0, Lcom/android/safetycenter/data/SafetySourceDataValidator;->mPackageManager:Landroid/content/pm/PackageManager;

    const/4 v5, 0x1

    invoke-virtual {v4, p1, v3, v5}, Landroid/content/pm/PackageManager;->hasSigningCertificate(Ljava/lang/String;[BI)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 233
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Package: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " has expected signature"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_13 .. :try_end_3e} :catch_40

    move v1, v5

    goto :goto_7

    :catch_40
    move-exception p0

    .line 237
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to parse signing certificate: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 238
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :cond_64
    return v1
.end method

.method private isExternalSafetySourceActive(ZLjava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 179
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataValidator;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    if-eqz p1, :cond_5

    const/4 p3, 0x0

    .line 180
    :cond_5
    invoke-virtual {p0, p2, p3}, Lcom/android/safetycenter/SafetyCenterConfigReader;->isExternalSafetySourceActive(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_23

    .line 183
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Call ignored as safety source "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " is not currently active"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SafetySourceDataValidat"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_23
    return p0
.end method

.method private validateCallingPackage(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 192
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    .line 200
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_62

    .line 205
    :cond_11
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getPackageCertificateHashes()Ljava/util/Set;

    move-result-object p1

    .line 206
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const-string v1, "SafetySourceDataValidat"

    if-eqz v0, :cond_27

    .line 207
    const-string p0, "No cert check requested for package "

    invoke-virtual {p0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 211
    :cond_27
    invoke-direct {p0, p2, p1}, Lcom/android/safetycenter/data/SafetySourceDataValidator;->checkCerts(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p1

    if-nez p1, :cond_62

    .line 214
    invoke-static {p2}, Lcom/android/safetycenter/SafetyCenterFlags;->getAdditionalAllowedPackageCerts(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object p1

    .line 212
    invoke-direct {p0, p2, p1}, Lcom/android/safetycenter/data/SafetySourceDataValidator;->checkCerts(Ljava/lang/String;Ljava/util/Set;)Z

    move-result p0

    if-eqz p0, :cond_38

    goto :goto_62

    .line 215
    :cond_38
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Package: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", for source: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is signed with invalid signature"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid signature for package "

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_62
    :goto_62
    return-void

    .line 193
    :cond_63
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected package name: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", for safety source: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method validateRequest(Landroid/safetycenter/SafetySourceData;ZLjava/lang/String;Ljava/lang/String;I)Z
    .registers 12

    .line 82
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataValidator;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    .line 83
    invoke-virtual {v0, p3, p4}, Lcom/android/safetycenter/SafetyCenterConfigReader;->getExternalSafetySource(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;

    move-result-object v0

    if-eqz v0, :cond_d5

    .line 88
    invoke-virtual {v0}, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->getSafetySource()Landroid/safetycenter/config/SafetySource;

    move-result-object v1

    if-nez p2, :cond_11

    .line 90
    invoke-direct {p0, v1, p4, p3}, Lcom/android/safetycenter/data/SafetySourceDataValidator;->validateCallingPackage(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    :cond_11
    iget-object v2, p0, Lcom/android/safetycenter/data/SafetySourceDataValidator;->mContext:Landroid/content/Context;

    .line 94
    invoke-static {p5, v2}, Lcom/android/safetycenter/UserProfileGroup;->getProfileTypeOfUser(ILandroid/content/Context;)I

    move-result p5

    .line 95
    invoke-static {v1, p5}, Lcom/android/safetycenter/SafetySources;->supportsProfileType(Landroid/safetycenter/config/SafetySource;I)Z

    move-result v2

    if-eqz v2, :cond_cc

    if-nez p1, :cond_24

    .line 105
    invoke-direct {p0, p2, p3, p4}, Lcom/android/safetycenter/data/SafetySourceDataValidator;->isExternalSafetySourceActive(ZLjava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 109
    :cond_24
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceData;->getStatus()Landroid/safetycenter/SafetySourceStatus;

    move-result-object p5

    .line 111
    invoke-virtual {v1}, Landroid/safetycenter/config/SafetySource;->getType()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_39

    if-nez p5, :cond_32

    goto :goto_39

    .line 113
    :cond_32
    const-string p0, "Unexpected status for issue only safety source: "

    invoke-static {p0, p3}, Lcom/android/safetycenter/data/SafetySourceDataValidator$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_37
    const/4 p0, 0x0

    return p0

    .line 117
    :cond_39
    :goto_39
    invoke-virtual {v1}, Landroid/safetycenter/config/SafetySource;->getType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_4f

    .line 118
    invoke-virtual {v1}, Landroid/safetycenter/config/SafetySource;->getInitialDisplayState()I

    move-result v2

    if-eq v2, v3, :cond_4f

    if-eqz p5, :cond_49

    goto :goto_4f

    .line 121
    :cond_49
    const-string p0, "Missing status for dynamic safety source: "

    invoke-static {p0, p3}, Lcom/android/safetycenter/data/SafetySourceDataValidator$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_37

    .line 125
    :cond_4f
    :goto_4f
    const-string v2, "Unexpected severity level: "

    if-eqz p5, :cond_91

    .line 126
    invoke-virtual {p5}, Landroid/safetycenter/SafetySourceStatus;->getSeverityLevel()I

    move-result p5

    .line 128
    invoke-virtual {v0}, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->hasEntryInStatelessGroup()Z

    move-result v0

    if-eqz v0, :cond_7e

    const/16 v0, 0x64

    if-ne p5, v0, :cond_62

    goto :goto_7e

    .line 130
    :cond_62
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Safety source: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " is in a stateless group but specified a severity level: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7e
    :goto_7e
    const/16 v0, 0xc8

    .line 140
    invoke-virtual {v1}, Landroid/safetycenter/config/SafetySource;->getMaxSeverityLevel()I

    move-result v3

    .line 138
    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-gt p5, v0, :cond_8b

    goto :goto_91

    .line 143
    :cond_8b
    const-string p0, ", for safety source: "

    invoke-static {v2, p5, p0, p3}, Lcom/android/safetycenter/data/SafetySourceDataValidator$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_37

    .line 151
    :cond_91
    :goto_91
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceData;->getIssues()Ljava/util/List;

    move-result-object p1

    const/4 p5, 0x0

    .line 153
    :goto_96
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p5, v0, :cond_c7

    .line 154
    invoke-interface {p1, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/safetycenter/SafetySourceIssue;

    .line 155
    invoke-virtual {v0}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v3

    .line 156
    invoke-virtual {v1}, Landroid/safetycenter/config/SafetySource;->getMaxSeverityLevel()I

    move-result v4

    const-string v5, ", for issue in safety source: "

    if-gt v3, v4, :cond_c2

    .line 164
    invoke-virtual {v0}, Landroid/safetycenter/SafetySourceIssue;->getIssueCategory()I

    move-result v0

    .line 165
    invoke-static {v0, p3}, Lcom/android/safetycenter/SafetyCenterFlags;->isIssueCategoryAllowedForSource(ILjava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_bb

    add-int/lit8 p5, p5, 0x1

    goto :goto_96

    .line 166
    :cond_bb
    const-string p0, "Unexpected issue category: "

    invoke-static {p0, v0, v5, p3}, Lcom/android/safetycenter/data/SafetySourceDataValidator$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_37

    .line 157
    :cond_c2
    invoke-static {v2, v3, v5, p3}, Lcom/android/safetycenter/data/SafetySourceDataValidator$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_37

    .line 174
    :cond_c7
    invoke-direct {p0, p2, p3, p4}, Lcom/android/safetycenter/data/SafetySourceDataValidator;->isExternalSafetySourceActive(ZLjava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 96
    :cond_cc
    const-string p0, "Unexpected profile type: "

    const-string p1, " for safety source: "

    invoke-static {p0, p5, p1, p3}, Lcom/android/safetycenter/data/SafetySourceDataValidator$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_37

    .line 85
    :cond_d5
    const-string p0, "Unexpected safety source: "

    invoke-static {p0, p3}, Lcom/android/safetycenter/data/SafetySourceDataValidator$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_37
.end method
