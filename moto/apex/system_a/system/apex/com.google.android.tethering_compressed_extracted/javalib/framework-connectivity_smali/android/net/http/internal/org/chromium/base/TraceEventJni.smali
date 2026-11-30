.class Landroid/net/http/internal/org/chromium/base/TraceEventJni;
.super Ljava/lang/Object;
.source "TraceEventJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static blacklist sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 12
    return-void
.end method

.method constructor blacklist <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;
    .registers 2

    .line 18
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 19
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 20
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    return-object v1

    .line 22
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/base/TraceEventJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    .line 26
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 27
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 29
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 30
    return-void
.end method


# virtual methods
.method public blacklist addViewDump(IIZZLjava/lang/String;Ljava/lang/String;J)V
    .registers 9
    .param p1, "id"    # I
    .param p2, "parentId"    # I
    .param p3, "isShown"    # Z
    .param p4, "isDirty"    # Z
    .param p5, "className"    # Ljava/lang/String;
    .param p6, "resourceName"    # Ljava/lang/String;
    .param p7, "activityProtoPtr"    # J

    .line 35
    nop

    .line 36
    nop

    .line 37
    invoke-static/range {p1 .. p8}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_addViewDump(IIZZLjava/lang/Object;Ljava/lang/Object;J)V

    .line 45
    return-void
.end method

.method public blacklist begin(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "arg"    # Ljava/lang/String;

    .line 49
    nop

    .line 50
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_begin(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 51
    return-void
.end method

.method public blacklist beginToplevel(Ljava/lang/String;)V
    .registers 2
    .param p1, "target"    # Ljava/lang/String;

    .line 55
    nop

    .line 56
    invoke-static {p1}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_beginToplevel(Ljava/lang/Object;)V

    .line 57
    return-void
.end method

.method public blacklist beginWithIntArg(Ljava/lang/String;I)V
    .registers 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "arg"    # I

    .line 61
    nop

    .line 62
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_beginWithIntArg(Ljava/lang/Object;I)V

    .line 63
    return-void
.end method

.method public blacklist end(Ljava/lang/String;J)V
    .registers 4
    .param p1, "arg"    # Ljava/lang/String;
    .param p2, "flow"    # J

    .line 67
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_end(Ljava/lang/Object;J)V

    .line 68
    return-void
.end method

.method public blacklist endToplevel()V
    .registers 1

    .line 72
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_endToplevel()V

    .line 73
    return-void
.end method

.method public blacklist finishAsync(J)V
    .registers 3
    .param p1, "id"    # J

    .line 77
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_finishAsync(J)V

    .line 78
    return-void
.end method

.method public blacklist initViewHierarchyDump(JLjava/lang/Object;)V
    .registers 4
    .param p1, "id"    # J
    .param p3, "list"    # Ljava/lang/Object;

    .line 82
    nop

    .line 83
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_initViewHierarchyDump(JLjava/lang/Object;)V

    .line 84
    return-void
.end method

.method public blacklist instant(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "arg"    # Ljava/lang/String;

    .line 88
    nop

    .line 89
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_instant(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 90
    return-void
.end method

.method public blacklist instantAndroidIPC(Ljava/lang/String;J)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "durMs"    # J

    .line 94
    nop

    .line 95
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_instantAndroidIPC(Ljava/lang/Object;J)V

    .line 96
    return-void
.end method

.method public blacklist instantAndroidToolbar(III)V
    .registers 4
    .param p1, "blockReason"    # I
    .param p2, "allowReason"    # I
    .param p3, "snapshotDiff"    # I

    .line 100
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_instantAndroidToolbar(III)V

    .line 104
    return-void
.end method

.method public blacklist registerEnabledObserver()V
    .registers 1

    .line 108
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_registerEnabledObserver()V

    .line 109
    return-void
.end method

.method public blacklist startActivityDump(Ljava/lang/String;J)J
    .registers 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "dumpProtoPtr"    # J

    .line 113
    nop

    .line 114
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_startActivityDump(Ljava/lang/Object;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist startAsync(Ljava/lang/String;J)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "id"    # J

    .line 121
    nop

    .line 122
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_startAsync(Ljava/lang/Object;J)V

    .line 123
    return-void
.end method

.method public blacklist startupActivityStart(JJ)V
    .registers 5
    .param p1, "activityId"    # J
    .param p3, "startTimeMs"    # J

    .line 127
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_startupActivityStart(JJ)V

    .line 130
    return-void
.end method

.method public blacklist startupLaunchCause(JJI)V
    .registers 6
    .param p1, "activityId"    # J
    .param p3, "startTimeMs"    # J
    .param p5, "launchCause"    # I

    .line 134
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_startupLaunchCause(JJI)V

    .line 138
    return-void
.end method

.method public blacklist startupTimeToFirstVisibleContent2(JJJ)V
    .registers 7
    .param p1, "activityId"    # J
    .param p3, "startTimeMs"    # J
    .param p5, "durationMs"    # J

    .line 142
    invoke-static/range {p1 .. p6}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_startupTimeToFirstVisibleContent2(JJJ)V

    .line 146
    return-void
.end method

.method public blacklist viewHierarchyDumpEnabled()Z
    .registers 2

    .line 150
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_viewHierarchyDumpEnabled()Z

    move-result v0

    return v0
.end method

.method public blacklist webViewStartupFirstInstance(JJZ)V
    .registers 6
    .param p1, "startTimeMs"    # J
    .param p3, "durationMs"    # J
    .param p5, "includedGlobalStartup"    # Z

    .line 155
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_webViewStartupFirstInstance(JJZ)V

    .line 159
    return-void
.end method

.method public blacklist webViewStartupNotFirstInstance(JJ)V
    .registers 5
    .param p1, "startTimeMs"    # J
    .param p3, "durationMs"    # J

    .line 163
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_webViewStartupNotFirstInstance(JJ)V

    .line 166
    return-void
.end method

.method public blacklist webViewStartupStage1(JJ)V
    .registers 5
    .param p1, "startTimeMs"    # J
    .param p3, "durationMs"    # J

    .line 170
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_webViewStartupStage1(JJ)V

    .line 173
    return-void
.end method

.method public blacklist webViewStartupStartChromiumLocked(JJIII)V
    .registers 8
    .param p1, "startTimeMs"    # J
    .param p3, "durationMs"    # J
    .param p5, "startCallSite"    # I
    .param p6, "finishCallSite"    # I
    .param p7, "startupMode"    # I

    .line 177
    invoke-static/range {p1 .. p7}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_webViewStartupStartChromiumLocked(JJIII)V

    .line 183
    return-void
.end method

.method public blacklist webViewStartupTotalFactoryInit(JJ)V
    .registers 5
    .param p1, "startTimeMs"    # J
    .param p3, "durationMs"    # J

    .line 187
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_TraceEvent_webViewStartupTotalFactoryInit(JJ)V

    .line 190
    return-void
.end method
