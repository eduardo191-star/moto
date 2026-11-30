.class Lcom/android/server/connectivity/PacProxyService$2;
.super Landroid/content/BroadcastReceiver;
.source "PacProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/connectivity/PacProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/connectivity/PacProxyService;


# direct methods
.method public static synthetic $r8$lambda$3aEkSFzVUMzWuIuS7ivLlHXx5Y0(Lcom/android/server/connectivity/PacProxyService$2;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/connectivity/PacProxyService$2;->lambda$onReceive$0(Landroid/content/Intent;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/connectivity/PacProxyService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/connectivity/PacProxyService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 166
    iput-object p1, p0, Lcom/android/server/connectivity/PacProxyService$2;->this$0:Lcom/android/server/connectivity/PacProxyService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0(Landroid/content/Intent;)V
    .registers 6
    .param p1, "intent"    # Landroid/content/Intent;

    .line 173
    const-string v0, "PacProxyService"

    const-string v1, ""

    .line 175
    .local v1, "packageName":Ljava/lang/String;
    :try_start_4
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->getEncodedSchemeSpecificPart()Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 176
    const-string v2, "com.google.android.webview"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 177
    const-string v2, "Webview replaced"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    iget-object v2, p0, Lcom/android/server/connectivity/PacProxyService$2;->this$0:Lcom/android/server/connectivity/PacProxyService;

    invoke-static {v2}, Lcom/android/server/connectivity/PacProxyService;->-$$Nest$mrebind(Lcom/android/server/connectivity/PacProxyService;)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_1f} :catch_20

    goto :goto_22

    .line 180
    :catch_20
    move-exception v2

    goto :goto_23

    .line 182
    :cond_22
    :goto_22
    goto :goto_29

    .line 180
    :goto_23
    nop

    .line 181
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "Error in get package name"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 183
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_29
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 168
    if-nez p2, :cond_3

    return-void

    .line 169
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 170
    .local v0, "action":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    packed-switch v1, :pswitch_data_34

    :cond_e
    goto :goto_19

    :pswitch_f
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    const/4 v1, 0x0

    goto :goto_1a

    :goto_19
    const/4 v1, -0x1

    :goto_1a
    packed-switch v1, :pswitch_data_3a

    .line 186
    const-string v1, "PacProxyService"

    const-string v2, "Unrecognized action. No action has been taken."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_33

    .line 172
    :pswitch_25
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/android/server/connectivity/PacProxyService$2$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p2}, Lcom/android/server/connectivity/PacProxyService$2$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/connectivity/PacProxyService$2;Landroid/content/Intent;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 183
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 184
    nop

    .line 188
    :goto_33
    return-void

    :pswitch_data_34
    .packed-switch -0x304ed112
        :pswitch_f
    .end packed-switch

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_25
    .end packed-switch
.end method
