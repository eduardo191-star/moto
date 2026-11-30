.class Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;
.super Ljava/lang/Object;
.source "NetworkChangeNotifierJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;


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

.method public static blacklist get()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;
    .registers 2

    .line 18
    sget-object v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 19
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 20
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;

    return-object v1

    .line 22
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;

    .line 26
    sget-object v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 27
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 29
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 30
    return-void
.end method


# virtual methods
.method public blacklist notifyConnectionCostChanged(JI)V
    .registers 4
    .param p1, "nativePtr"    # J
    .param p3, "newConnectionCost"    # I

    .line 35
    nop

    .line 36
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyConnectionCostChanged(JI)V

    .line 39
    return-void
.end method

.method public blacklist notifyConnectionSubtypeChanged(JI)V
    .registers 4
    .param p1, "nativePtr"    # J
    .param p3, "subType"    # I

    .line 43
    nop

    .line 44
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyConnectionSubtypeChanged(JI)V

    .line 47
    return-void
.end method

.method public blacklist notifyConnectionTypeChanged(JIJ)V
    .registers 6
    .param p1, "nativePtr"    # J
    .param p3, "newConnectionType"    # I
    .param p4, "defaultNetId"    # J

    .line 51
    nop

    .line 52
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyConnectionTypeChanged(JIJ)V

    .line 56
    return-void
.end method

.method public blacklist notifyOfNetworkConnect(JJI)V
    .registers 6
    .param p1, "nativePtr"    # J
    .param p3, "netId"    # J
    .param p5, "connectionType"    # I

    .line 60
    nop

    .line 61
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyOfNetworkConnect(JJI)V

    .line 65
    return-void
.end method

.method public blacklist notifyOfNetworkDisconnect(JJ)V
    .registers 5
    .param p1, "nativePtr"    # J
    .param p3, "netId"    # J

    .line 69
    nop

    .line 70
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyOfNetworkDisconnect(JJ)V

    .line 73
    return-void
.end method

.method public blacklist notifyOfNetworkSoonToDisconnect(JJ)V
    .registers 5
    .param p1, "nativePtr"    # J
    .param p3, "netId"    # J

    .line 77
    nop

    .line 78
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyOfNetworkSoonToDisconnect(JJ)V

    .line 81
    return-void
.end method

.method public blacklist notifyPurgeActiveNetworkList(J[J)V
    .registers 4
    .param p1, "nativePtr"    # J
    .param p3, "activeNetIds"    # [J

    .line 85
    nop

    .line 86
    nop

    .line 87
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyPurgeActiveNetworkList(JLjava/lang/Object;)V

    .line 90
    return-void
.end method
