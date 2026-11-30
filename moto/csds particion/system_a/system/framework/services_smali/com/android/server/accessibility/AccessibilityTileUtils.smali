.class public Lcom/android/server/accessibility/AccessibilityTileUtils;
.super Ljava/lang/Object;
.source "AccessibilityTileUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AccessibilityTileUtils"


# direct methods
.method public static synthetic $r8$lambda$Oos7u-JbDCrRVuSrqmT1kE0YGRw(Landroid/content/Context;Landroid/content/pm/PackageManagerInternal;ILjava/util/Set;Landroid/accessibilityservice/AccessibilityServiceInfo;)V
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/server/accessibility/AccessibilityTileUtils;->lambda$getValidA11yTileServices$0(Landroid/content/Context;Landroid/content/pm/PackageManagerInternal;ILjava/util/Set;Landroid/accessibilityservice/AccessibilityServiceInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yloXV6SHJLyDBW74g8cd0k0xyrc(Landroid/content/Context;Landroid/content/pm/PackageManagerInternal;ILjava/util/Set;Landroid/accessibilityservice/AccessibilityShortcutInfo;)V
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/server/accessibility/AccessibilityTileUtils;->lambda$getValidA11yTileServices$1(Landroid/content/Context;Landroid/content/pm/PackageManagerInternal;ILjava/util/Set;Landroid/accessibilityservice/AccessibilityShortcutInfo;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getValidA11yTileServices(Landroid/content/Context;Landroid/content/pm/PackageManagerInternal;Ljava/util/List;Ljava/util/List;I)Ljava/util/Set;
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "pm"    # Landroid/content/pm/PackageManagerInternal;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ljava/util/List;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/pm/PackageManagerInternal;",
            "Ljava/util/List<",
            "Landroid/accessibilityservice/AccessibilityServiceInfo;",
            ">;",
            "Ljava/util/List<",
            "Landroid/accessibilityservice/AccessibilityShortcutInfo;",
            ">;I)",
            "Ljava/util/Set<",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation

    .line 136
    .local p2, "accessibilityServiceInfos":Ljava/util/List;, "Ljava/util/List<Landroid/accessibilityservice/AccessibilityServiceInfo;>;"
    .local p3, "accessibilityShortcutInfos":Ljava/util/List;, "Ljava/util/List<Landroid/accessibilityservice/AccessibilityShortcutInfo;>;"
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 137
    .local v0, "validA11yTileServices":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/ComponentName;>;"
    if-nez p1, :cond_8

    .line 138
    return-object v0

    .line 141
    :cond_8
    if-eqz p2, :cond_12

    .line 142
    new-instance v1, Lcom/android/server/accessibility/AccessibilityTileUtils$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p4, v0}, Lcom/android/server/accessibility/AccessibilityTileUtils$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroid/content/pm/PackageManagerInternal;ILjava/util/Set;)V

    invoke-interface {p2, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 163
    :cond_12
    if-eqz p3, :cond_1c

    .line 164
    new-instance v1, Lcom/android/server/accessibility/AccessibilityTileUtils$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p4, v0}, Lcom/android/server/accessibility/AccessibilityTileUtils$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Landroid/content/pm/PackageManagerInternal;ILjava/util/Set;)V

    invoke-interface {p3, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 180
    :cond_1c
    return-object v0
.end method

.method private static isComponentValidTileService(Landroid/content/Context;Landroid/content/pm/PackageManagerInternal;Landroid/content/ComponentName;I)Z
    .registers 13
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "pm"    # Landroid/content/pm/PackageManagerInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "componentName"    # Landroid/content/ComponentName;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "userId"    # I

    .line 59
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.service.quicksettings.action.QS_TILE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 60
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {v0, p2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 62
    nop

    .line 63
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveTypeIfNeeded(Landroid/content/ContentResolver;)Ljava/lang/String;

    move-result-object v4

    .line 66
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v8

    .line 62
    const-wide/16 v5, 0x0

    move-object v2, p1

    move-object v3, v0

    move v7, p3

    invoke-virtual/range {v2 .. v8}, Landroid/content/pm/PackageManagerInternal;->resolveService(Landroid/content/Intent;Ljava/lang/String;JII)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    .line 68
    .local v1, "resolveInfo":Landroid/content/pm/ResolveInfo;
    const/4 v2, 0x0

    const-string v3, "AccessibilityTileUtils"

    if-eqz v1, :cond_29

    iget-object v4, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-nez v4, :cond_2a

    :cond_29
    goto :goto_8f

    .line 73
    :cond_2a
    iget-object v4, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 74
    .local v4, "serviceInfo":Landroid/content/pm/ServiceInfo;
    iget-boolean v5, v4, Landroid/content/pm/ServiceInfo;->exported:Z

    if-nez v5, :cond_45

    .line 75
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "TileService is not exported: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    return v2

    .line 79
    :cond_45
    const-string v5, "android.permission.BIND_QUICK_SETTINGS_TILE"

    iget-object v6, v4, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_64

    .line 80
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "TileService is not protected by BIND_QUICK_SETTINGS_TILE permission: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    return v2

    .line 85
    :cond_64
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v5

    invoke-virtual {p1, p2, v5, p3}, Landroid/content/pm/PackageManagerInternal;->getComponentEnabledSetting(Landroid/content/ComponentName;II)I

    move-result v5

    .line 86
    .local v5, "enabledSetting":I
    iget-boolean v6, v4, Landroid/content/pm/ServiceInfo;->enabled:Z

    invoke-static {v5, v6}, Lcom/android/server/accessibility/AccessibilityTileUtils;->resolveEnabledComponent(IZ)Z

    move-result v6

    if-nez v6, :cond_8d

    .line 87
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "TileService is not enabled: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    return v2

    .line 91
    :cond_8d
    const/4 v2, 0x1

    return v2

    .line 69
    .end local v4    # "serviceInfo":Landroid/content/pm/ServiceInfo;
    .end local v5    # "enabledSetting":I
    :goto_8f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "TileService could not be resolved: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    return v2
.end method

.method private static synthetic lambda$getValidA11yTileServices$0(Landroid/content/Context;Landroid/content/pm/PackageManagerInternal;ILjava/util/Set;Landroid/accessibilityservice/AccessibilityServiceInfo;)V
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pm"    # Landroid/content/pm/PackageManagerInternal;
    .param p2, "userId"    # I
    .param p3, "validA11yTileServices"    # Ljava/util/Set;
    .param p4, "a11yServiceInfo"    # Landroid/accessibilityservice/AccessibilityServiceInfo;

    .line 144
    invoke-virtual {p4}, Landroid/accessibilityservice/AccessibilityServiceInfo;->getTileServiceName()Ljava/lang/String;

    move-result-object v0

    .line 145
    .local v0, "tileServiceName":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2d

    .line 146
    invoke-virtual {p4}, Landroid/accessibilityservice/AccessibilityServiceInfo;->getResolveInfo()Landroid/content/pm/ResolveInfo;

    move-result-object v1

    .line 147
    .local v1, "resolveInfo":Landroid/content/pm/ResolveInfo;
    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v3, v3, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v4, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v4, v4, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    .local v2, "a11yFeature":Landroid/content/ComponentName;
    new-instance v3, Landroid/content/ComponentName;

    .line 152
    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    .local v3, "tileService":Landroid/content/ComponentName;
    invoke-static {p0, p1, v3, p2}, Lcom/android/server/accessibility/AccessibilityTileUtils;->isComponentValidTileService(Landroid/content/Context;Landroid/content/pm/PackageManagerInternal;Landroid/content/ComponentName;I)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 156
    invoke-interface {p3, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 159
    .end local v1    # "resolveInfo":Landroid/content/pm/ResolveInfo;
    .end local v2    # "a11yFeature":Landroid/content/ComponentName;
    .end local v3    # "tileService":Landroid/content/ComponentName;
    :cond_2d
    return-void
.end method

.method private static synthetic lambda$getValidA11yTileServices$1(Landroid/content/Context;Landroid/content/pm/PackageManagerInternal;ILjava/util/Set;Landroid/accessibilityservice/AccessibilityShortcutInfo;)V
    .registers 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pm"    # Landroid/content/pm/PackageManagerInternal;
    .param p2, "userId"    # I
    .param p3, "validA11yTileServices"    # Ljava/util/Set;
    .param p4, "a11yShortcutInfo"    # Landroid/accessibilityservice/AccessibilityShortcutInfo;

    .line 166
    invoke-virtual {p4}, Landroid/accessibilityservice/AccessibilityShortcutInfo;->getTileServiceName()Ljava/lang/String;

    move-result-object v0

    .line 167
    .local v0, "tileServiceName":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_20

    .line 168
    invoke-virtual {p4}, Landroid/accessibilityservice/AccessibilityShortcutInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    .line 169
    .local v1, "a11yFeature":Landroid/content/ComponentName;
    new-instance v2, Landroid/content/ComponentName;

    .line 170
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    .local v2, "tileService":Landroid/content/ComponentName;
    invoke-static {p0, p1, v2, p2}, Lcom/android/server/accessibility/AccessibilityTileUtils;->isComponentValidTileService(Landroid/content/Context;Landroid/content/pm/PackageManagerInternal;Landroid/content/ComponentName;I)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 173
    invoke-interface {p3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 176
    .end local v1    # "a11yFeature":Landroid/content/ComponentName;
    .end local v2    # "tileService":Landroid/content/ComponentName;
    :cond_20
    return-void
.end method

.method private static resolveEnabledComponent(IZ)Z
    .registers 3
    .param p0, "pmResult"    # I
    .param p1, "defaultValue"    # Z

    .line 107
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    .line 108
    return v0

    .line 110
    :cond_4
    if-nez p0, :cond_7

    .line 111
    return p1

    .line 113
    :cond_7
    const/4 v0, 0x0

    return v0
.end method
