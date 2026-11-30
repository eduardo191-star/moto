.class public final Lcom/android/safetycenter/SafetyCenterConfigReader;
.super Ljava/lang/Object;
.source "SafetyCenterConfigReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;,
        Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;,
        Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;
    }
.end annotation


# instance fields
.field private mConfigInternalFromXml:Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

.field private mConfigInternalOverrideForTests:Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

.field private final mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;


# direct methods
.method constructor <init>(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)V
    .registers 2

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    return-void
.end method

.method private getCurrentConfigInternal()Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;
    .registers 2

    .line 224
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mConfigInternalFromXml:Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 226
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mConfigInternalOverrideForTests:Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    if-nez v0, :cond_c

    .line 227
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mConfigInternalFromXml:Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    return-object p0

    :cond_c
    return-object v0
.end method

.method private loadSafetyCenterConfig()Landroid/safetycenter/config/SafetyCenterConfig;
    .registers 4

    .line 235
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getSafetyCenterConfig()Ljava/io/InputStream;

    move-result-object v0

    const/4 v1, 0x0

    .line 236
    const-string v2, "SafetyCenterConfigReade"

    if-nez v0, :cond_11

    .line 237
    const-string p0, "Cannot access Safety Center config file"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 241
    :cond_11
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 244
    :try_start_17
    invoke-static {v0, p0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseXmlResource(Ljava/io/InputStream;Landroid/content/res/Resources;)Landroid/safetycenter/config/SafetyCenterConfig;

    move-result-object p0

    .line 245
    const-string v0, "SafetyCenterConfig loaded successfully"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Lcom/android/safetycenter/config/ParseException; {:try_start_17 .. :try_end_20} :catch_21

    return-object p0

    :catch_21
    move-exception p0

    .line 248
    const-string v0, "Cannot parse SafetyCenterConfig"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method


# virtual methods
.method clearConfigOverrideForTests()V
    .registers 2

    const/4 v0, 0x0

    .line 104
    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mConfigInternalOverrideForTests:Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    return-void
.end method

.method dump(Ljava/io/PrintWriter;)V
    .registers 5

    .line 255
    const-string v0, "XML CONFIG"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mConfigInternalFromXml:Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 257
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 258
    const-string v0, "OVERRIDE CONFIG"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 259
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mConfigInternalOverrideForTests:Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 260
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method getBroadcasts()Ljava/util/List;
    .registers 1

    .line 218
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader;->getCurrentConfigInternal()Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    move-result-object p0

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->-$$Nest$mgetBroadcasts(Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getExternalSafetySource(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;
    .registers 4

    .line 142
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mConfigInternalOverrideForTests:Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    .line 143
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mConfigInternalFromXml:Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v0, :cond_14

    .line 146
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->-$$Nest$mgetExternalSafetySources(Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;)Landroid/util/ArrayMap;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;

    return-object p0

    .line 150
    :cond_14
    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->-$$Nest$mgetExternalSafetySources(Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;)Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;

    .line 152
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->-$$Nest$mgetExternalSafetySources(Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;)Landroid/util/ArrayMap;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;

    if-eqz v0, :cond_39

    .line 156
    invoke-virtual {v0}, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->getSafetySource()Landroid/safetycenter/config/SafetySource;

    move-result-object p1

    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 155
    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    return-object v0

    :cond_39
    if-eqz p0, :cond_4a

    .line 163
    invoke-virtual {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->getSafetySource()Landroid/safetycenter/config/SafetySource;

    move-result-object p1

    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 162
    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4a

    return-object p0

    :cond_4a
    if-eqz v0, :cond_4d

    return-object v0

    :cond_4d
    return-object p0
.end method

.method public getLoggableSafetySourcesGroups()Ljava/util/List;
    .registers 1

    .line 122
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader;->getCurrentConfigInternal()Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    move-result-object p0

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->-$$Nest$mgetLoggableSourcesGroups(Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method getSafetyCenterConfig()Landroid/safetycenter/config/SafetyCenterConfig;
    .registers 1

    .line 109
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader;->getCurrentConfigInternal()Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    move-result-object p0

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->-$$Nest$mgetSafetyCenterConfig(Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;)Landroid/safetycenter/config/SafetyCenterConfig;

    move-result-object p0

    return-object p0
.end method

.method public getSafetySourcesGroups()Ljava/util/List;
    .registers 1

    .line 114
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader;->getCurrentConfigInternal()Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    move-result-object p0

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->-$$Nest$mgetSafetyCenterConfig(Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;)Landroid/safetycenter/config/SafetyCenterConfig;

    move-result-object p0

    invoke-virtual {p0}, Landroid/safetycenter/config/SafetyCenterConfig;->getSafetySourcesGroups()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public isExternalSafetySourceActive(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 191
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader;->getCurrentConfigInternal()Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    move-result-object p0

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->-$$Nest$mgetExternalSafetySources(Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;)Landroid/util/ArrayMap;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;

    if-nez p0, :cond_12

    const/4 p0, 0x0

    return p0

    :cond_12
    if-nez p2, :cond_16

    const/4 p0, 0x1

    return p0

    .line 199
    :cond_16
    invoke-virtual {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->getSafetySource()Landroid/safetycenter/config/SafetySource;

    move-result-object p0

    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySource;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 198
    invoke-static {p0, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isExternalSafetySourceFromRealConfig(Ljava/lang/String;)Z
    .registers 2

    .line 208
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mConfigInternalFromXml:Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->-$$Nest$mgetExternalSafetySources(Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;)Landroid/util/ArrayMap;

    move-result-object p0

    .line 210
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method loadConfig()Z
    .registers 2

    .line 81
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader;->loadSafetyCenterConfig()Landroid/safetycenter/config/SafetyCenterConfig;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 85
    :cond_8
    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->-$$Nest$smfrom(Landroid/safetycenter/config/SafetyCenterConfig;)Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    move-result-object v0

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mConfigInternalFromXml:Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    const/4 p0, 0x1

    return p0
.end method

.method setConfigOverrideForTests(Landroid/safetycenter/config/SafetyCenterConfig;)V
    .registers 2

    .line 96
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->-$$Nest$smfrom(Landroid/safetycenter/config/SafetyCenterConfig;)Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    move-result-object p1

    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader;->mConfigInternalOverrideForTests:Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    return-void
.end method
