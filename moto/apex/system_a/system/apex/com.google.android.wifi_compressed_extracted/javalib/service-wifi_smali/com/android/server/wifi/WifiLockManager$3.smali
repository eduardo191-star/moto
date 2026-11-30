.class Lcom/android/server/wifi/WifiLockManager$3;
.super Ljava/lang/Object;
.source "WifiLockManager.java"

# interfaces
.implements Landroid/app/ActivityManager$OnUidImportanceListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiLockManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiLockManager;)V
    .registers 2

    .line 196
    iput-object p1, p0, Lcom/android/server/wifi/WifiLockManager$3;->this$0:Lcom/android/server/wifi/WifiLockManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUidImportance(II)V
    .registers 3

    .line 199
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager$3;->this$0:Lcom/android/server/wifi/WifiLockManager;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/WifiLockManager;->-$$Nest$monAppForeground(Lcom/android/server/wifi/WifiLockManager;II)V

    return-void
.end method
