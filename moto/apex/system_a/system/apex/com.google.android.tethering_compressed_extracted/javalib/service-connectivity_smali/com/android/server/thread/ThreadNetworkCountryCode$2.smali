.class Lcom/android/server/thread/ThreadNetworkCountryCode$2;
.super Landroid/content/BroadcastReceiver;
.source "ThreadNetworkCountryCode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/thread/ThreadNetworkCountryCode;->registerTelephonyCountryCodeCallback()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;


# direct methods
.method constructor <init>(Lcom/android/server/thread/ThreadNetworkCountryCode;)V
    .registers 2

    .line 412
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$2;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    .line 415
    const-string p1, "android.telephony.extra.SLOT_INDEX"

    const/4 v0, -0x1

    .line 416
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 420
    const-string v0, "android.telephony.extra.NETWORK_COUNTRY"

    .line 421
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 423
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_1a

    .line 424
    const-string v1, "android.telephony.extra.LAST_KNOWN_NETWORK_COUNTRY"

    .line 425
    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_1b

    :cond_1a
    const/4 p2, 0x0

    .line 429
    :goto_1b
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$2;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    invoke-static {p0, p1, v0, p2}, Lcom/android/server/thread/ThreadNetworkCountryCode;->-$$Nest$msetTelephonyCountryCodeAndLastKnownCountryCode(Lcom/android/server/thread/ThreadNetworkCountryCode;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
