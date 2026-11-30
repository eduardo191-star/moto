.class Landroid/net/http/internal/org/chromium/base/CommandLineJni;
.super Ljava/lang/Object;
.source "CommandLineJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static blacklist sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 14
    return-void
.end method

.method constructor blacklist <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist get()Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;
    .registers 2

    .line 20
    sget-object v0, Landroid/net/http/internal/org/chromium/base/CommandLineJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 21
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 22
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;

    return-object v1

    .line 24
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/base/CommandLineJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/base/CommandLineJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;

    .line 28
    sget-object v0, Landroid/net/http/internal/org/chromium/base/CommandLineJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 29
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/CommandLineJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 31
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/base/CommandLineJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 32
    return-void
.end method


# virtual methods
.method public blacklist appendSwitchWithValue(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p1, "switchString"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 37
    nop

    .line 38
    nop

    .line 39
    invoke-static {p1, p2}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_CommandLine_appendSwitchWithValue(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 42
    return-void
.end method

.method public blacklist appendSwitchesAndArguments([Ljava/lang/String;)V
    .registers 2
    .param p1, "array"    # [Ljava/lang/String;

    .line 46
    nop

    .line 47
    invoke-static {p1}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_CommandLine_appendSwitchesAndArguments(Ljava/lang/Object;)V

    .line 49
    return-void
.end method

.method public blacklist getSwitchValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p1, "switchString"    # Ljava/lang/String;

    .line 53
    nop

    .line 54
    invoke-static {p1}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_CommandLine_getSwitchValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSwitches()Ljava/util/Map;
    .registers 2

    .line 60
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_CommandLine_getSwitches()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method public blacklist hasSwitch(Ljava/lang/String;)Z
    .registers 3
    .param p1, "switchString"    # Ljava/lang/String;

    .line 65
    nop

    .line 66
    invoke-static {p1}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_CommandLine_hasSwitch(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist init(Ljava/util/List;)V
    .registers 2
    .param p1, "args"    # Ljava/util/List;

    .line 72
    nop

    .line 73
    invoke-static {p1}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_CommandLine_init(Ljava/lang/Object;)V

    .line 74
    return-void
.end method

.method public blacklist removeSwitch(Ljava/lang/String;)V
    .registers 2
    .param p1, "switchString"    # Ljava/lang/String;

    .line 78
    nop

    .line 79
    invoke-static {p1}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_CommandLine_removeSwitch(Ljava/lang/Object;)V

    .line 80
    return-void
.end method
