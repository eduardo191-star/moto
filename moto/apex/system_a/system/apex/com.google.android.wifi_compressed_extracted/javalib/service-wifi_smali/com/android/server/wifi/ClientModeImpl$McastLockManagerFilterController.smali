.class Lcom/android/server/wifi/ClientModeImpl$McastLockManagerFilterController;
.super Ljava/lang/Object;
.source "ClientModeImpl.java"

# interfaces
.implements Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 2

    .line 1111
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$McastLockManagerFilterController;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public startFilteringMulticastPackets()V
    .registers 2

    .line 1116
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$McastLockManagerFilterController;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msetMulticastFilter(Lcom/android/server/wifi/ClientModeImpl;Z)V

    return-void
.end method

.method public stopFilteringMulticastPackets()V
    .registers 2

    .line 1123
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$McastLockManagerFilterController;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msetMulticastFilter(Lcom/android/server/wifi/ClientModeImpl;Z)V

    return-void
.end method
