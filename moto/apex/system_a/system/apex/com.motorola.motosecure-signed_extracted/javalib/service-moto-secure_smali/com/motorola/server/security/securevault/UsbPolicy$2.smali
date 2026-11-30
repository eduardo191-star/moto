.class Lcom/motorola/server/security/securevault/UsbPolicy$2;
.super Ljava/lang/Object;
.source "UsbPolicy.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/securevault/UsbPolicy;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/securevault/UsbPolicy;Ljava/lang/String;)V
    .registers 3

    .line 184
    iput-object p1, p0, Lcom/motorola/server/security/securevault/UsbPolicy$2;->this$0:Lcom/motorola/server/security/securevault/UsbPolicy;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/UsbPolicy$2;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 187
    iget-object v0, p0, Lcom/motorola/server/security/securevault/UsbPolicy$2;->this$0:Lcom/motorola/server/security/securevault/UsbPolicy;

    .line 188
    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "display"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 189
    invoke-virtual {v0}, Landroid/hardware/display/DisplayManager;->getDisplays()[Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_38

    .line 190
    array-length v1, v0

    if-lez v1, :cond_38

    .line 191
    iget-object v1, p0, Lcom/motorola/server/security/securevault/UsbPolicy$2;->this$0:Lcom/motorola/server/security/securevault/UsbPolicy;

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Landroid/content/Context;->createDisplayContext(Landroid/view/Display;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_38

    .line 193
    iget-object p0, p0, Lcom/motorola/server/security/securevault/UsbPolicy$2;->val$text:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_38
    return-void
.end method
