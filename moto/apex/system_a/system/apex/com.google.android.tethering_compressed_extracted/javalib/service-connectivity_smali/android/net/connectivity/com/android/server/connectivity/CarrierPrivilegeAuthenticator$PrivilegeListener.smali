.class Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;
.super Ljava/lang/Object;
.source "CarrierPrivilegeAuthenticator.java"

# interfaces
.implements Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PrivilegeListener"
.end annotation


# instance fields
.field public final mLogicalSlot:I

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;I)V
    .registers 3

    .line 195
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 196
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->mLogicalSlot:I

    return-void
.end method


# virtual methods
.method public onCarrierServiceChanged(Ljava/lang/String;I)V
    .registers 8

    .line 202
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Landroid/os/Handler;

    move-result-object p1

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 203
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->-$$Nest$fgetmLock(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 204
    :try_start_10
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->-$$Nest$fgetmCarrierServiceUidWithSubId(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Landroid/util/SparseArray;

    move-result-object v0

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->mLogicalSlot:I

    .line 205
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;

    .line 206
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->mLogicalSlot:I

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->getSubId(I)I

    move-result v1

    .line 207
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->-$$Nest$fgetmCarrierServiceUidWithSubId(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Landroid/util/SparseArray;

    move-result-object v2

    iget v3, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->mLogicalSlot:I

    new-instance v4, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;

    invoke-direct {v4, p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    if-eqz v0, :cond_6b

    .line 210
    iget p2, v0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mUid:I

    const/4 v1, -0x1

    if-eq p2, v1, :cond_6b

    iget p2, v0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mSubId:I

    if-eq p2, v1, :cond_6b

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->-$$Nest$fgetmCarrierServiceUidWithSubId(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Landroid/util/SparseArray;

    move-result-object p2

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->mLogicalSlot:I

    .line 213
    invoke-virtual {p2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6b

    .line 214
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->-$$Nest$fgetmListener(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Ljava/util/function/BiConsumer;

    move-result-object p0

    iget p2, v0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mUid:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget v0, v0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mSubId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, p2, v0}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_6b

    :catchall_69
    move-exception p0

    goto :goto_6d

    .line 216
    :cond_6b
    :goto_6b
    monitor-exit p1

    return-void

    :goto_6d
    monitor-exit p1
    :try_end_6e
    .catchall {:try_start_10 .. :try_end_6e} :catchall_69

    throw p0
.end method
