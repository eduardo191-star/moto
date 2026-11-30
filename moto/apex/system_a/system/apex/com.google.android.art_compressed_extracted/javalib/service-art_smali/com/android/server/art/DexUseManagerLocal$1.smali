.class Lcom/android/server/art/DexUseManagerLocal$1;
.super Landroid/content/BroadcastReceiver;
.source "DexUseManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/art/DexUseManagerLocal;->systemReady()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/art/DexUseManagerLocal;


# direct methods
.method constructor <init>(Lcom/android/server/art/DexUseManagerLocal;)V
    .registers 2

    .line 197
    iput-object p1, p0, Lcom/android/server/art/DexUseManagerLocal$1;->this$0:Lcom/android/server/art/DexUseManagerLocal;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 200
    invoke-virtual {p1, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 201
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$1;->this$0:Lcom/android/server/art/DexUseManagerLocal;

    invoke-static {p0}, Lcom/android/server/art/DexUseManagerLocal;->-$$Nest$msave(Lcom/android/server/art/DexUseManagerLocal;)V

    return-void
.end method
