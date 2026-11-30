.class Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies$1;
.super Ljava/lang/Object;
.source "PermissionMonitor.java"

# interfaces
.implements Lcom/android/server/permission/PermissionBpfMap;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->registerBpfMap(Ljava/util/function/Consumer;Ljava/util/function/Consumer;Ljava/util/function/Consumer;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$removeAppId:Ljava/util/function/Consumer;

.field final synthetic val$removeUser:Ljava/util/function/Consumer;

.field final synthetic val$setUidsPermissionBits:Ljava/util/function/Consumer;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;Ljava/util/function/Consumer;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)V
    .registers 5

    .line 340
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies$1;->val$setUidsPermissionBits:Ljava/util/function/Consumer;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies$1;->val$removeAppId:Ljava/util/function/Consumer;

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies$1;->val$removeUser:Ljava/util/function/Consumer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public removeAppId(I)V
    .registers 2

    .line 349
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies$1;->val$removeAppId:Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public removeUser(I)V
    .registers 2

    .line 354
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies$1;->val$removeUser:Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public setUidsPermissionBits(Landroid/util/SparseIntArray;)V
    .registers 2

    .line 344
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies$1;->val$setUidsPermissionBits:Ljava/util/function/Consumer;

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method
