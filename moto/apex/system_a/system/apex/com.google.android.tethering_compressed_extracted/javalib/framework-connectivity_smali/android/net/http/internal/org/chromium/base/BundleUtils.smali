.class public Landroid/net/http/internal/org/chromium/base/BundleUtils;
.super Ljava/lang/Object;
.source "BundleUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/BundleUtils$SplitCompatClassLoader;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist LOADED_SPLITS_KEY:Ljava/lang/String; = "split_compat_loaded_splits"

.field private static final blacklist TAG:Ljava/lang/String; = "BundleUtils"

.field private static final blacklist sCachedClassLoaders:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sHasSplits:Ljava/lang/Boolean;

.field private static final blacklist sInflationClassLoaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sSplitCompatClassLoaderInstance:Landroid/net/http/internal/org/chromium/base/BundleUtils$SplitCompatClassLoader;

.field private static blacklist sSplitsToRestore:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetsInflationClassLoaders()Ljava/util/Map;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sInflationClassLoaders:Ljava/util/Map;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsSplitsToRestore()Ljava/util/ArrayList;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sSplitsToRestore:Ljava/util/ArrayList;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfputsSplitsToRestore(Ljava/util/ArrayList;)V
    .registers 1

    sput-object p0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sSplitsToRestore:Ljava/util/ArrayList;

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 40
    nop

    .line 47
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sCachedClassLoaders:Landroid/util/ArrayMap;

    .line 49
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 50
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sInflationClassLoaders:Ljava/util/Map;

    .line 49
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist cacheAndValidateSplitClassLoader(Landroid/content/Context;Ljava/lang/String;)V
    .registers 10
    .param p0, "splitContext"    # Landroid/content/Context;
    .param p1, "splitName"    # Ljava/lang/String;

    .line 146
    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ClassLoader;->getParent()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 147
    .local v0, "parent":Ljava/lang/ClassLoader;
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 154
    .local v1, "appContext":Landroid/content/Context;
    const-class v2, Landroid/net/http/internal/org/chromium/base/BundleUtils;

    .line 155
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_26

    if-eqz v1, :cond_26

    .line 157
    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_26

    const/4 v2, 0x1

    goto :goto_27

    :cond_26
    const/4 v2, 0x0

    .line 158
    .local v2, "shouldReplaceClassLoader":Z
    :goto_27
    sget-object v3, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sCachedClassLoaders:Landroid/util/ArrayMap;

    monitor-enter v3

    .line 159
    if-eqz v2, :cond_46

    :try_start_2c
    sget-object v4, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sCachedClassLoaders:Landroid/util/ArrayMap;

    invoke-virtual {v4, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_46

    .line 160
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->getSplitApkPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 163
    .local v4, "apkPath":Ljava/lang/String;
    sget-object v5, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sCachedClassLoaders:Landroid/util/ArrayMap;

    new-instance v6, Ldalvik/system/PathClassLoader;

    .line 164
    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    invoke-direct {v6, v4, v7}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    .line 163
    invoke-virtual {v5, p1, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    .end local v4    # "apkPath":Ljava/lang/String;
    :cond_46
    sget-object v4, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sCachedClassLoaders:Landroid/util/ArrayMap;

    invoke-virtual {v4, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ClassLoader;

    .line 169
    .local v4, "cachedClassLoader":Ljava/lang/ClassLoader;
    if-eqz v4, :cond_5f

    .line 170
    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_68

    .line 172
    const/4 v2, 0x1

    .line 173
    invoke-static {p0, v4}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->replaceClassLoader(Landroid/content/Context;Ljava/lang/ClassLoader;)V

    goto :goto_68

    .line 176
    :cond_5f
    sget-object v5, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sCachedClassLoaders:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    invoke-virtual {v5, p1, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    .end local v4    # "cachedClassLoader":Ljava/lang/ClassLoader;
    :cond_68
    :goto_68
    monitor-exit v3
    :try_end_69
    .catchall {:try_start_2c .. :try_end_69} :catchall_80

    .line 179
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Android.IsolatedSplits.ClassLoaderReplaced."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Landroid/net/http/internal/org/chromium/base/metrics/RecordHistogram;->recordBooleanHistogram(Ljava/lang/String;Z)V

    .line 182
    return-void

    .line 178
    :catchall_80
    move-exception v4

    :try_start_81
    monitor-exit v3
    :try_end_82
    .catchall {:try_start_81 .. :try_end_82} :catchall_80

    throw v4
.end method

.method public static blacklist canLoadClass(Ljava/lang/ClassLoader;Ljava/lang/String;)Z
    .registers 4
    .param p0, "classLoader"    # Ljava/lang/ClassLoader;
    .param p1, "className"    # Ljava/lang/String;

    .line 324
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_4} :catch_6

    .line 325
    const/4 v0, 0x1

    return v0

    .line 326
    :catch_6
    move-exception v1

    .line 327
    .local v1, "e":Ljava/lang/ClassNotFoundException;
    return v0
.end method

.method public static blacklist checkContextClassLoader(Landroid/content/Context;Landroid/app/Activity;)V
    .registers 7
    .param p0, "baseContext"    # Landroid/content/Context;
    .param p1, "activity"    # Landroid/app/Activity;

    .line 232
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 233
    .local v0, "activityClassLoader":Ljava/lang/ClassLoader;
    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 234
    .local v1, "contextClassLoader":Ljava/lang/ClassLoader;
    if-eq v0, v1, :cond_2c

    .line 235
    nop

    .line 238
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 235
    const-string v3, "BundleUtils"

    const-string v4, "Mismatched ClassLoaders between Activity and context (fixing): %s"

    invoke-static {v3, v4, v2}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 239
    invoke-static {p0, v0}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->replaceClassLoader(Landroid/content/Context;Ljava/lang/ClassLoader;)V

    .line 242
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    .line 243
    .local v2, "intent":Landroid/content/Intent;
    if-eqz v2, :cond_2c

    .line 244
    invoke-virtual {v2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    .line 245
    .local v3, "bundle":Landroid/os/Bundle;
    if-eqz v3, :cond_2c

    .line 246
    invoke-virtual {v3, v0}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 250
    .end local v2    # "intent":Landroid/content/Intent;
    .end local v3    # "bundle":Landroid/os/Bundle;
    :cond_2c
    return-void
.end method

.method public static blacklist createContextForInflation(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Context;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "splitName"    # Ljava/lang/String;

    .line 271
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->isIsolatedSplitInstalled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 272
    return-object p0

    .line 274
    :cond_7
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->registerSplitClassLoaderForInflation(Ljava/lang/String;)Ljava/lang/ClassLoader;

    move-result-object v0

    .line 275
    .local v0, "splitClassLoader":Ljava/lang/ClassLoader;
    new-instance v1, Landroid/net/http/internal/org/chromium/base/BundleUtils$1;

    invoke-direct {v1, p0, v0}, Landroid/net/http/internal/org/chromium/base/BundleUtils$1;-><init>(Landroid/content/Context;Ljava/lang/ClassLoader;)V

    return-object v1
.end method

.method public static blacklist createIsolatedSplitContext(Ljava/lang/String;)Landroid/content/Context;
    .registers 4
    .param p0, "splitName"    # Ljava/lang/String;

    .line 126
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->isIsolatedSplitInstalled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 128
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    return-object v0

    .line 134
    :cond_b
    :try_start_b
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->allowDiskReads()Landroid/net/http/internal/org/chromium/base/StrictModeContext;

    move-result-object v0
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_b .. :try_end_f} :catch_2c

    .line 135
    .local v0, "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    :try_start_f
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 136
    .local v1, "app":Landroid/content/Context;
    invoke-virtual {v1, p0}, Landroid/content/Context;->createContextForSplit(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v2
    :try_end_17
    .catchall {:try_start_f .. :try_end_17} :catchall_20

    .line 137
    .end local v1    # "app":Landroid/content/Context;
    .local v2, "context":Landroid/content/Context;
    if-eqz v0, :cond_1c

    :try_start_19
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V

    .line 138
    .end local v0    # "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    :cond_1c
    invoke-static {v2, p0}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->cacheAndValidateSplitClassLoader(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_19 .. :try_end_1f} :catch_2c

    .line 139
    return-object v2

    .line 134
    .end local v2    # "context":Landroid/content/Context;
    .restart local v0    # "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    :catchall_20
    move-exception v1

    if-eqz v0, :cond_2b

    :try_start_23
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_2b

    :catchall_27
    move-exception v2

    :try_start_28
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "splitName":Ljava/lang/String;
    :cond_2b
    :goto_2b
    throw v1
    :try_end_2c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_28 .. :try_end_2c} :catch_2c

    .line 140
    .end local v0    # "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    .restart local p0    # "splitName":Ljava/lang/String;
    :catch_2c
    move-exception v0

    .line 141
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/JavaUtils;->throwUnchecked(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public static blacklist getInstalledSplitNamesForLogging()Ljava/lang/String;
    .registers 3

    .line 82
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->hasAnyInstalledSplits()Z

    move-result v0

    if-nez v0, :cond_9

    .line 83
    const-string v0, "<none>"

    return-object v0

    .line 86
    :cond_9
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 87
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    const-string v1, ","

    iget-object v2, v0, Landroid/content/pm/ApplicationInfo;->splitNames:[Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getNativeLibraryPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "libraryName"    # Ljava/lang/String;
    .param p1, "splitName"    # Ljava/lang/String;

    .line 204
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->allowDiskReads()Landroid/net/http/internal/org/chromium/base/StrictModeContext;

    move-result-object v0

    .line 208
    .local v0, "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    :try_start_4
    const-class v1, Landroid/net/http/internal/org/chromium/base/BundleUtils;

    .line 209
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    check-cast v1, Ldalvik/system/BaseDexClassLoader;

    .line 210
    invoke-virtual {v1, p0}, Ldalvik/system/BaseDexClassLoader;->findLibrary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_4d

    .line 211
    .local v1, "path":Ljava/lang/String;
    if-eqz v1, :cond_19

    .line 212
    nop

    .line 228
    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V

    .line 212
    :cond_18
    return-object v1

    .line 217
    :cond_19
    :try_start_19
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    .line 218
    .local v2, "classLoader":Ljava/lang/ClassLoader;
    instance-of v3, v2, Ldalvik/system/BaseDexClassLoader;

    if-eqz v3, :cond_2e

    .line 219
    move-object v3, v2

    check-cast v3, Ldalvik/system/BaseDexClassLoader;

    invoke-virtual {v3, p0}, Ldalvik/system/BaseDexClassLoader;->findLibrary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v1, v3

    goto :goto_3a

    .line 220
    :cond_2e
    instance-of v3, v2, Landroid/net/http/internal/org/chromium/base/WrappedClassLoader;

    if-eqz v3, :cond_3a

    .line 221
    move-object v3, v2

    check-cast v3, Landroid/net/http/internal/org/chromium/base/WrappedClassLoader;

    invoke-virtual {v3, p0}, Landroid/net/http/internal/org/chromium/base/WrappedClassLoader;->findLibrary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_39
    .catchall {:try_start_19 .. :try_end_39} :catchall_4d

    move-object v1, v3

    .line 223
    :cond_3a
    :goto_3a
    if-eqz v1, :cond_43

    .line 224
    nop

    .line 228
    if-eqz v0, :cond_42

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V

    .line 224
    :cond_42
    return-object v1

    .line 227
    :cond_43
    :try_start_43
    invoke-static {p0, p1}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->getSplitApkLibraryPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_47
    .catchall {:try_start_43 .. :try_end_47} :catchall_4d

    .line 228
    if-eqz v0, :cond_4c

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V

    .line 227
    :cond_4c
    return-object v3

    .line 204
    .end local v1    # "path":Ljava/lang/String;
    .end local v2    # "classLoader":Ljava/lang/ClassLoader;
    :catchall_4d
    move-exception v1

    if-eqz v0, :cond_58

    :try_start_50
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_54

    goto :goto_58

    :catchall_54
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_58
    :goto_58
    throw v1
.end method

.method public static blacklist getOrCreateSplitClassLoader(Ljava/lang/String;)Ljava/lang/ClassLoader;
    .registers 4
    .param p0, "splitName"    # Ljava/lang/String;

    .line 296
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->isIsolatedSplitInstalled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 298
    const-class v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    return-object v0

    .line 301
    :cond_d
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sCachedClassLoaders:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 302
    :try_start_10
    sget-object v1, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sCachedClassLoaders:Landroid/util/ArrayMap;

    invoke-virtual {v1, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ClassLoader;

    .line 303
    .local v1, "ret":Ljava/lang/ClassLoader;
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_10 .. :try_end_19} :catchall_31

    .line 305
    if-nez v1, :cond_30

    .line 307
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->createIsolatedSplitContext(Ljava/lang/String;)Landroid/content/Context;

    .line 308
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sCachedClassLoaders:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 309
    :try_start_21
    sget-object v2, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sCachedClassLoaders:Landroid/util/ArrayMap;

    invoke-virtual {v2, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ClassLoader;

    move-object v1, v2

    .line 310
    nop

    .line 311
    monitor-exit v0

    goto :goto_30

    :catchall_2d
    move-exception v2

    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_2d

    throw v2

    .line 313
    :cond_30
    :goto_30
    return-object v1

    .line 303
    .end local v1    # "ret":Ljava/lang/ClassLoader;
    :catchall_31
    move-exception v1

    :try_start_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    throw v1
.end method

.method private static blacklist getSplitApkLibraryPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p0, "libraryName"    # Ljava/lang/String;
    .param p1, "splitName"    # Ljava/lang/String;

    .line 423
    nop

    .line 427
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->getSplitApkPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 428
    .local v0, "apkPath":Ljava/lang/String;
    if-nez v0, :cond_9

    .line 429
    const/4 v1, 0x0

    return-object v1

    .line 433
    :cond_9
    :try_start_9
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 434
    .local v1, "info":Landroid/content/pm/ApplicationInfo;
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "primaryCpuAbi"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 436
    .local v2, "primaryCpuAbi":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "!/lib/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p0}, Ljava/lang/System;->mapLibraryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_46
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_9 .. :try_end_46} :catch_47

    return-object v3

    .line 437
    .end local v1    # "info":Landroid/content/pm/ApplicationInfo;
    .end local v2    # "primaryCpuAbi":Ljava/lang/String;
    :catch_47
    move-exception v1

    .line 438
    .local v1, "e":Ljava/lang/ReflectiveOperationException;
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/JavaUtils;->throwUnchecked(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method private static blacklist getSplitApkPath(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p0, "splitName"    # Ljava/lang/String;

    .line 98
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 99
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    iget-object v1, v0, Landroid/content/pm/ApplicationInfo;->splitNames:[Ljava/lang/String;

    .line 100
    .local v1, "splitNames":[Ljava/lang/String;
    const/4 v2, 0x0

    if-nez v1, :cond_e

    .line 101
    return-object v2

    .line 103
    :cond_e
    invoke-static {v1, p0}, Ljava/util/Arrays;->binarySearch([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    .line 104
    .local v3, "idx":I
    if-gez v3, :cond_15

    goto :goto_19

    :cond_15
    iget-object v2, v0, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    aget-object v2, v2, v3

    :goto_19
    return-object v2
.end method

.method public static blacklist getSplitCompatClassLoader()Ljava/lang/ClassLoader;
    .registers 1

    .line 336
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sSplitCompatClassLoaderInstance:Landroid/net/http/internal/org/chromium/base/BundleUtils$SplitCompatClassLoader;

    if-nez v0, :cond_b

    .line 337
    new-instance v0, Landroid/net/http/internal/org/chromium/base/BundleUtils$SplitCompatClassLoader;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/BundleUtils$SplitCompatClassLoader;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sSplitCompatClassLoaderInstance:Landroid/net/http/internal/org/chromium/base/BundleUtils$SplitCompatClassLoader;

    .line 339
    :cond_b
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sSplitCompatClassLoaderInstance:Landroid/net/http/internal/org/chromium/base/BundleUtils$SplitCompatClassLoader;

    return-object v0
.end method

.method public static blacklist hasAnyInstalledSplits()Z
    .registers 3

    .line 69
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sHasSplits:Ljava/lang/Boolean;

    if-nez v0, :cond_1e

    .line 70
    nop

    .line 71
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 72
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    iget-object v1, v0, Landroid/content/pm/ApplicationInfo;->splitNames:[Ljava/lang/String;

    .line 73
    .local v1, "splitNames":[Ljava/lang/String;
    if-eqz v1, :cond_16

    array-length v2, v1

    if-lez v2, :cond_16

    const/4 v2, 0x1

    goto :goto_17

    :cond_16
    const/4 v2, 0x0

    :goto_17
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    sput-object v2, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sHasSplits:Ljava/lang/Boolean;

    .line 74
    .end local v0    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v1    # "splitNames":[Ljava/lang/String;
    nop

    .line 78
    :cond_1e
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sHasSplits:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static blacklist isIsolatedSplitInstalled(Ljava/lang/String;)Z
    .registers 3
    .param p0, "splitName"    # Ljava/lang/String;

    .line 112
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->hasAnyInstalledSplits()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 113
    return v1

    .line 115
    :cond_8
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->getSplitApkPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    const/4 v1, 0x1

    :cond_f
    return v1
.end method

.method static synthetic blacklist lambda$setHasSplitsForTesting$0(Ljava/lang/Boolean;)V
    .registers 1
    .param p0, "oldVal"    # Ljava/lang/Boolean;

    .line 93
    sput-object p0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sHasSplits:Ljava/lang/Boolean;

    return-void
.end method

.method public static blacklist newInstance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .param p0, "className"    # Ljava/lang/String;
    .param p1, "splitName"    # Ljava/lang/String;

    .line 257
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->getOrCreateSplitClassLoader(Ljava/lang/String;)Ljava/lang/ClassLoader;

    move-result-object v0

    .line 259
    .local v0, "classLoader":Ljava/lang/ClassLoader;
    :try_start_4
    invoke-virtual {v0, p0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1
    :try_end_c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_c} :catch_d

    return-object v1

    .line 260
    :catch_d
    move-exception v1

    .line 261
    .local v1, "e":Ljava/lang/ReflectiveOperationException;
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/JavaUtils;->throwUnchecked(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public static blacklist registerSplitClassLoaderForInflation(Ljava/lang/String;)Ljava/lang/ClassLoader;
    .registers 3
    .param p0, "splitName"    # Ljava/lang/String;

    .line 317
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->getOrCreateSplitClassLoader(Ljava/lang/String;)Ljava/lang/ClassLoader;

    move-result-object v0

    .line 318
    .local v0, "splitClassLoader":Ljava/lang/ClassLoader;
    sget-object v1, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sInflationClassLoaders:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    return-object v0
.end method

.method public static blacklist replaceClassLoader(Landroid/content/Context;Ljava/lang/ClassLoader;)V
    .registers 4
    .param p0, "baseContext"    # Landroid/content/Context;
    .param p1, "classLoader"    # Ljava/lang/ClassLoader;

    .line 186
    nop

    :goto_1
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_d

    .line 187
    move-object v0, p0

    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_1

    .line 192
    :cond_d
    :try_start_d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mClassLoader"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 193
    .local v0, "classLoaderField":Ljava/lang/reflect/Field;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 194
    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_d .. :try_end_1e} :catch_20

    .line 197
    .end local v0    # "classLoaderField":Ljava/lang/reflect/Field;
    nop

    .line 198
    return-void

    .line 195
    :catch_20
    move-exception v0

    .line 196
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/JavaUtils;->throwUnchecked(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public static blacklist resetForTesting()V
    .registers 1

    .line 60
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sCachedClassLoaders:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 61
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sInflationClassLoaders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 62
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sSplitCompatClassLoaderInstance:Landroid/net/http/internal/org/chromium/base/BundleUtils$SplitCompatClassLoader;

    .line 63
    sput-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sSplitsToRestore:Ljava/util/ArrayList;

    .line 64
    return-void
.end method

.method public static blacklist restoreLoadedSplits(Landroid/os/Bundle;)V
    .registers 4
    .param p0, "savedInstanceState"    # Landroid/os/Bundle;

    .line 348
    if-nez p0, :cond_3

    .line 349
    return-void

    .line 351
    :cond_3
    const-string v0, "split_compat_loaded_splits"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sSplitsToRestore:Ljava/util/ArrayList;

    .line 353
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sSplitsToRestore:Ljava/util/ArrayList;

    if-eqz v0, :cond_25

    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sSplitsToRestore:Ljava/util/ArrayList;

    const-string v1, "google3"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 354
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sSplitsToRestore:Ljava/util/ArrayList;

    const-string v2, "on_demand"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 355
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sSplitsToRestore:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 357
    :cond_25
    return-void
.end method

.method public static blacklist saveLoadedSplits(Landroid/os/Bundle;)V
    .registers 3
    .param p0, "outState"    # Landroid/os/Bundle;

    .line 343
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sInflationClassLoaders:Ljava/util/Map;

    .line 344
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 343
    const-string v1, "split_compat_loaded_splits"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 345
    return-void
.end method

.method public static blacklist setHasSplitsForTesting(Z)V
    .registers 3
    .param p0, "newVal"    # Z

    .line 91
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sHasSplits:Ljava/lang/Boolean;

    .line 92
    .local v0, "oldVal":Ljava/lang/Boolean;
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Landroid/net/http/internal/org/chromium/base/BundleUtils;->sHasSplits:Ljava/lang/Boolean;

    .line 93
    new-instance v1, Landroid/net/http/internal/org/chromium/base/BundleUtils$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Landroid/net/http/internal/org/chromium/base/BundleUtils$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Boolean;)V

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 94
    return-void
.end method
