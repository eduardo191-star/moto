.class Lcom/android/server/uwb/secure/FiRaSecureChannel$1;
.super Landroid/os/Handler;
.source "FiRaSecureChannel.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/secure/FiRaSecureChannel;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/secure/FiRaSecureChannel;Landroid/os/Looper;)V
    .registers 3

    .line 113
    iput-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel$1;->this$0:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 2

    .line 116
    iget-object p0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel$1;->this$0:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->handleScMessage(Landroid/os/Message;)V

    return-void
.end method
