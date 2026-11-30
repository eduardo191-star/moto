.class Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneSwitcherNetworkRequestListener;
.super Lcom/android/internal/telephony/NetworkFactory;
.source "PhoneSwitcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/data/PhoneSwitcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PhoneSwitcherNetworkRequestListener"
.end annotation


# instance fields
.field private final blacklist mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;


# direct methods
.method public constructor blacklist <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;Lcom/android/internal/telephony/data/PhoneSwitcher;)V
    .registers 6

    .line 1097
    const-string v0, "PhoneSwitcherNetworkRequstListener"

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/internal/telephony/NetworkFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    .line 1098
    iput-object p4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneSwitcherNetworkRequestListener;->mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    return-void
.end method


# virtual methods
.method protected blacklist needNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 4
    .param p1    # Landroid/net/NetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1103
    sget-boolean v0, Lcom/android/internal/telephony/data/PhoneSwitcher;->VDBG:Z

    if-eqz v0, :cond_18

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "needNetworkFor "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkFactory;->log(Ljava/lang/String;)V

    .line 1104
    :cond_18
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneSwitcherNetworkRequestListener;->mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    const/16 v0, 0x67

    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    .line 1105
    iput-object p1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1106
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method protected blacklist releaseNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 4
    .param p1    # Landroid/net/NetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1111
    sget-boolean v0, Lcom/android/internal/telephony/data/PhoneSwitcher;->VDBG:Z

    if-eqz v0, :cond_18

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "releaseNetworkFor "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkFactory;->log(Ljava/lang/String;)V

    .line 1112
    :cond_18
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneSwitcherNetworkRequestListener;->mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    const/16 v0, 0x68

    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    .line 1113
    iput-object p1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1114
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
