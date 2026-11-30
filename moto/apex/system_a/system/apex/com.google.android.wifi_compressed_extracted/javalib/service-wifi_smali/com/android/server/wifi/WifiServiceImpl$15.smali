.class Lcom/android/server/wifi/WifiServiceImpl$15;
.super Ljava/lang/Object;
.source "WifiServiceImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 6598
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$15;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 6602
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$15;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 6603
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$15;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$menableVerboseLoggingInternal(Lcom/android/server/wifi/WifiServiceImpl;I)V

    :cond_e
    return-void
.end method
