.class Lcom/android/server/wifi/WifiMulticastLockManager$1;
.super Ljava/lang/Object;
.source "WifiMulticastLockManager.java"

# interfaces
.implements Landroid/app/ActivityManager$OnUidImportanceListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiMulticastLockManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiMulticastLockManager;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lcom/android/server/wifi/WifiMulticastLockManager$1;->this$0:Lcom/android/server/wifi/WifiMulticastLockManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUidImportance(II)V
    .registers 3

    .line 97
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager$1;->this$0:Lcom/android/server/wifi/WifiMulticastLockManager;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/WifiMulticastLockManager;->-$$Nest$mhandleImportanceChanged(Lcom/android/server/wifi/WifiMulticastLockManager;II)V

    return-void
.end method
