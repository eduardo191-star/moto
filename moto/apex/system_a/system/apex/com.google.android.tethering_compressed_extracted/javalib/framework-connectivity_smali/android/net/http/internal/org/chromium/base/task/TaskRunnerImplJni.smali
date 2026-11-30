.class Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImplJni;
.super Ljava/lang/Object;
.source "TaskRunnerImplJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$Natives;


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

.method public static blacklist get()Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$Natives;
    .registers 2

    .line 18
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImplJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 19
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 20
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$Natives;

    return-object v1

    .line 22
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImplJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImplJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$Natives;

    .line 26
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImplJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 27
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImplJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 29
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImplJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 30
    return-void
.end method


# virtual methods
.method public blacklist destroy(J)V
    .registers 3
    .param p1, "nativeTaskRunnerAndroid"    # J

    .line 35
    nop

    .line 36
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_task_TaskRunnerImpl_destroy(J)V

    .line 38
    return-void
.end method

.method public blacklist init(II)J
    .registers 5
    .param p1, "taskRunnerType"    # I
    .param p2, "taskTraits"    # I

    .line 42
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_task_TaskRunnerImpl_init(II)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist postDelayedTask(JJI)V
    .registers 6
    .param p1, "nativeTaskRunnerAndroid"    # J
    .param p3, "delay"    # J
    .param p5, "taskIndex"    # I

    .line 49
    nop

    .line 50
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_task_TaskRunnerImpl_postDelayedTask(JJI)V

    .line 54
    return-void
.end method

.method public blacklist postDelayedTaskWithLocation(JJILjava/lang/String;Ljava/lang/String;I)V
    .registers 9
    .param p1, "nativeTaskRunnerAndroid"    # J
    .param p3, "delay"    # J
    .param p5, "taskIndex"    # I
    .param p6, "fileName"    # Ljava/lang/String;
    .param p7, "functionName"    # Ljava/lang/String;
    .param p8, "lineNumber"    # I

    .line 58
    nop

    .line 59
    nop

    .line 60
    nop

    .line 61
    invoke-static/range {p1 .. p8}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_task_TaskRunnerImpl_postDelayedTaskWithLocation(JJILjava/lang/Object;Ljava/lang/Object;I)V

    .line 68
    return-void
.end method
