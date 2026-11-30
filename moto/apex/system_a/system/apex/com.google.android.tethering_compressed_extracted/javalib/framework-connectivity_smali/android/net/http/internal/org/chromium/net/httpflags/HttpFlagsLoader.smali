.class public final Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;
.super Ljava/lang/Object;
.source "HttpFlagsLoader.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field static final blacklist FLAGS_FILE_DIR_NAME:Ljava/lang/String; = "app_httpflags"

.field static final blacklist FLAGS_FILE_NAME:Ljava/lang/String; = "flags.binarypb"

.field static final blacklist FLAGS_FILE_PROVIDER_INTENT_ACTION:Ljava/lang/String; = "android.net.http.FLAGS_FILE_PROVIDER"

.field public static final blacklist LOG_FLAG_NAME:Ljava/lang/String; = "Cronet_log_me"

.field public static final blacklist TAG:Ljava/lang/String; = "HttpFlagsLoader"

.field private static blacklist sHttpFlags:Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;

.field private static final blacklist sLock:Ljava/lang/Object;

.field private static blacklist sVersion:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 49
    nop

    .line 61
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->sLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist flushHttpFlags()V
    .registers 1

    .line 105
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->sHttpFlags:Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;

    .line 106
    sput-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->sVersion:Ljava/lang/String;

    .line 107
    return-void
.end method

.method private static blacklist getFlagsFileFromProvider(Landroid/content/pm/ApplicationInfo;)Ljava/io/File;
    .registers 5
    .param p0, "providerApplicationInfo"    # Landroid/content/pm/ApplicationInfo;

    .line 181
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    .line 184
    nop

    .line 185
    iget-object v3, p0, Landroid/content/pm/ApplicationInfo;->deviceProtectedDataDir:Ljava/lang/String;

    .line 186
    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v3, "app_httpflags"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "flags.binarypb"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 181
    return-object v0
.end method

.method public static blacklist getHttpFlags(Landroid/content/Context;Ljava/lang/String;ZZ)Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;
    .registers 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "version"    # Ljava/lang/String;
    .param p2, "isLoadedFromApi"    # Z
    .param p3, "isTelemetryEnabled"    # Z

    .line 119
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 120
    nop

    .line 121
    :try_start_4
    sget-object v1, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->sVersion:Ljava/lang/String;

    if-eqz v1, :cond_19

    sget-object v1, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->sVersion:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_19

    .line 122
    :cond_11
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "getHttpFlags() called multiple times with different versions"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "version":Ljava/lang/String;
    .end local p2    # "isLoadedFromApi":Z
    .end local p3    # "isTelemetryEnabled":Z
    throw v1

    .line 125
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "version":Ljava/lang/String;
    .restart local p2    # "isLoadedFromApi":Z
    .restart local p3    # "isTelemetryEnabled":Z
    :cond_19
    :goto_19
    sget-object v1, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->sHttpFlags:Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;

    if-eqz v1, :cond_21

    sget-object v1, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->sHttpFlags:Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;

    monitor-exit v0

    return-object v1

    .line 126
    :cond_21
    sput-object p1, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->sVersion:Ljava/lang/String;

    .line 127
    const-string v1, "HttpFlagsLoader#getHttpFlags loading flags"

    .line 128
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v1
    :try_end_29
    .catchall {:try_start_4 .. :try_end_29} :catchall_95

    .line 130
    .local v1, "loadingHttpFlagsTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_29
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetManifest;->shouldReadHttpFlags(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_38

    .line 131
    const-string v2, "HttpFlagsLoader"

    const-string v3, "Not loading HTTP flags because they are disabled in the manifest"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    const/4 v2, 0x0

    .local v2, "flags":Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    goto :goto_3c

    .line 134
    .end local v2    # "flags":Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    :cond_38
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->load(Landroid/content/Context;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    move-result-object v2

    .line 138
    .restart local v2    # "flags":Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    :goto_3c
    if-eqz v2, :cond_40

    move-object v3, v2

    goto :goto_4a

    :cond_40
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->newBuilder()Landroid/net/http/internal/org/chromium/net/httpflags/Flags$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags$Builder;->build()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    .line 139
    :goto_4a
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 137
    invoke-static {v3, v4, p1, p3}, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;->resolve(Landroid/net/http/internal/org/chromium/net/httpflags/Flags;Ljava/lang/String;Ljava/lang/String;Z)Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;

    move-result-object v3

    sput-object v3, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->sHttpFlags:Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;

    .line 142
    sget-object v3, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->sHttpFlags:Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;

    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;->flags()Ljava/util/Map;

    move-result-object v3

    const-string v4, "Cronet_log_me"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;

    .line 143
    .local v3, "logMe":Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;
    if-eqz v3, :cond_7e

    .line 144
    const-string v4, "HttpFlagsLoader"

    const-string v5, "HTTP flags log line (%s): %s"

    .line 148
    if-eqz p2, :cond_6d

    const-string v6, "API"

    goto :goto_6f

    :cond_6d
    const-string v6, "Impl"

    :goto_6f
    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;->getStringValue()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    .line 146
    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 144
    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    :cond_7e
    sget-object v4, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->sHttpFlags:Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;
    :try_end_80
    .catchall {:try_start_29 .. :try_end_80} :catchall_87

    .line 151
    if-eqz v1, :cond_85

    :try_start_82
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    :cond_85
    monitor-exit v0
    :try_end_86
    .catchall {:try_start_82 .. :try_end_86} :catchall_95

    .line 150
    return-object v4

    .line 127
    .end local v2    # "flags":Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .end local v3    # "logMe":Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;
    :catchall_87
    move-exception v2

    if-eqz v1, :cond_92

    :try_start_8a
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_8d
    .catchall {:try_start_8a .. :try_end_8d} :catchall_8e

    goto :goto_92

    :catchall_8e
    move-exception v3

    :try_start_8f
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "version":Ljava/lang/String;
    .end local p2    # "isLoadedFromApi":Z
    .end local p3    # "isTelemetryEnabled":Z
    :cond_92
    :goto_92
    throw v2

    .line 152
    .end local v1    # "loadingHttpFlagsTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "version":Ljava/lang/String;
    .restart local p2    # "isLoadedFromApi":Z
    .restart local p3    # "isTelemetryEnabled":Z
    :goto_93
    monitor-exit v0
    :try_end_94
    .catchall {:try_start_8f .. :try_end_94} :catchall_95

    throw v1

    :catchall_95
    move-exception v1

    goto :goto_93
.end method

.method private static blacklist getProviderApplicationInfo(Landroid/content/Context;)Landroid/content/pm/ApplicationInfo;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 157
    nop

    .line 158
    const-string v0, "HttpFlagsLoader#getProviderApplicationInfo"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 159
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    nop

    .line 160
    :try_start_8
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.net.http.FLAGS_FILE_PROVIDER"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 161
    const/high16 v3, 0x100000

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->resolveService(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    .line 168
    .local v1, "resolveInfo":Landroid/content/pm/ResolveInfo;
    if-nez v1, :cond_2a

    .line 169
    const-string v2, "HttpFlagsLoader"

    const-string v3, "Unable to resolve the HTTP flags file provider package. This is expected if the host system is not set up to provide HTTP flags."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_22
    .catchall {:try_start_8 .. :try_end_22} :catchall_34

    .line 173
    nop

    .line 177
    if-eqz v0, :cond_28

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 173
    :cond_28
    const/4 v2, 0x0

    return-object v2

    .line 176
    :cond_2a
    :try_start_2a
    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    :try_end_2e
    .catchall {:try_start_2a .. :try_end_2e} :catchall_34

    .line 177
    if-eqz v0, :cond_33

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 176
    :cond_33
    return-object v2

    .line 157
    .end local v1    # "resolveInfo":Landroid/content/pm/ResolveInfo;
    :catchall_34
    move-exception v1

    if-eqz v0, :cond_3f

    :try_start_37
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_3b

    goto :goto_3f

    :catchall_3b
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3f
    :goto_3f
    throw v1
.end method

.method public static blacklist load(Landroid/content/Context;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 8
    .param p0, "context"    # Landroid/content/Context;

    .line 77
    const-string v0, "HttpFlagsLoader"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->getProviderApplicationInfo(Landroid/content/Context;)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 78
    .local v2, "providerApplicationInfo":Landroid/content/pm/ApplicationInfo;
    if-nez v2, :cond_a

    return-object v1

    .line 79
    :cond_a
    const-string v3, "Found application exporting HTTP flags: %s"

    iget-object v4, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 81
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 79
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-static {v2}, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->getFlagsFileFromProvider(Landroid/content/pm/ApplicationInfo;)Ljava/io/File;

    move-result-object v3

    .line 86
    .local v3, "flagsFile":Ljava/io/File;
    const-string v4, "HTTP flags file path: %s"

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    invoke-static {v3}, Landroid/net/http/internal/org/chromium/net/httpflags/HttpFlagsLoader;->loadFlagsFile(Ljava/io/File;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    move-result-object v4

    .line 89
    .local v4, "flags":Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    if-nez v4, :cond_35

    return-object v1

    .line 90
    :cond_35
    const/4 v5, 0x3

    invoke-static {v0, v5}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v5

    if-eqz v5, :cond_49

    .line 93
    const-string v5, "Successfully loaded HTTP flags: %s"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_49
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_49} :catch_4a

    .line 96
    :cond_49
    return-object v4

    .line 97
    .end local v2    # "providerApplicationInfo":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "flagsFile":Ljava/io/File;
    .end local v4    # "flags":Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    :catch_4a
    move-exception v2

    .line 98
    .local v2, "exception":Ljava/lang/RuntimeException;
    const-string v3, "Unable to load HTTP flags file"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 99
    return-object v1
.end method

.method private static blacklist loadFlagsFile(Ljava/io/File;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 6
    .param p0, "file"    # Ljava/io/File;

    .line 193
    const-string v0, "HttpFlagsLoader#loadFlagsFile"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 194
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_b
    .catch Ljava/io/FileNotFoundException; {:try_start_6 .. :try_end_b} :catch_2d
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_b} :catch_24
    .catchall {:try_start_6 .. :try_end_b} :catchall_22

    .line 195
    .local v1, "fileInputStream":Ljava/io/FileInputStream;
    :try_start_b
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->parseDelimitedFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    move-result-object v2
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_18

    .line 196
    :try_start_f
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_12
    .catch Ljava/io/FileNotFoundException; {:try_start_f .. :try_end_12} :catch_2d
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_12} :catch_24
    .catchall {:try_start_f .. :try_end_12} :catchall_22

    .line 207
    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 195
    :cond_17
    return-object v2

    .line 194
    :catchall_18
    move-exception v2

    :try_start_19
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_1d

    goto :goto_21

    :catchall_1d
    move-exception v3

    :try_start_1e
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "file":Ljava/io/File;
    :goto_21
    throw v2
    :try_end_22
    .catch Ljava/io/FileNotFoundException; {:try_start_1e .. :try_end_22} :catch_2d
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_22} :catch_24
    .catchall {:try_start_1e .. :try_end_22} :catchall_22

    .line 193
    .end local v1    # "fileInputStream":Ljava/io/FileInputStream;
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "file":Ljava/io/File;
    :catchall_22
    move-exception v1

    goto :goto_49

    .line 204
    :catch_24
    move-exception v1

    .line 205
    .local v1, "exception":Ljava/io/IOException;
    :try_start_25
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Unable to read HTTP flags file"

    invoke-direct {v2, v3, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "file":Ljava/io/File;
    throw v2

    .line 196
    .end local v1    # "exception":Ljava/io/IOException;
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "file":Ljava/io/File;
    :catch_2d
    move-exception v1

    .line 197
    .local v1, "exception":Ljava/io/FileNotFoundException;
    const-string v2, "HttpFlagsLoader"

    const-string v3, "HTTP flags file `%s` is missing. This is expected if HTTP flags functionality is currently disabled in the host system."

    .line 202
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 199
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 197
    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_41
    .catchall {:try_start_25 .. :try_end_41} :catchall_22

    .line 203
    nop

    .line 207
    if-eqz v0, :cond_47

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 203
    :cond_47
    const/4 v2, 0x0

    return-object v2

    .line 193
    .end local v1    # "exception":Ljava/io/FileNotFoundException;
    :goto_49
    if-eqz v0, :cond_53

    :try_start_4b
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_4f

    goto :goto_53

    :catchall_4f
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_53
    :goto_53
    throw v1
.end method
