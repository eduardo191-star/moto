.class Lcom/android/server/wifi/SsidTranslator$1;
.super Landroid/content/BroadcastReceiver;
.source "SsidTranslator.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SsidTranslator;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SsidTranslator;)V
    .registers 2

    .line 128
    iput-object p1, p0, Lcom/android/server/wifi/SsidTranslator$1;->this$0:Lcom/android/server/wifi/SsidTranslator;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 131
    const-string p1, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    return-void

    .line 134
    :cond_d
    iget-object p0, p0, Lcom/android/server/wifi/SsidTranslator$1;->this$0:Lcom/android/server/wifi/SsidTranslator;

    invoke-static {p0}, Lcom/android/server/wifi/SsidTranslator;->-$$Nest$mupdateCurrentLocaleCharset(Lcom/android/server/wifi/SsidTranslator;)V

    return-void
.end method
