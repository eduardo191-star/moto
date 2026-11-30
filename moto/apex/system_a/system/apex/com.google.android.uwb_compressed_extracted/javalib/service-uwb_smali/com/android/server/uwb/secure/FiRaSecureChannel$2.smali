.class Lcom/android/server/uwb/secure/FiRaSecureChannel$2;
.super Ljava/lang/Object;
.source "FiRaSecureChannel.java"

# interfaces
.implements Lcom/android/server/uwb/discovery/Transport$DataReceiver;


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/secure/FiRaSecureChannel;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/secure/FiRaSecureChannel;)V
    .registers 2

    .line 123
    iput-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel$2;->this$0:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDataReceived([B)V
    .registers 3

    .line 126
    iget-object p0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel$2;->this$0:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    iget-object p0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mWorkHandler:Landroid/os/Handler;

    const/4 v0, 0x5

    .line 127
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 126
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
