.class public Lcom/android/server/wifi/util/ActionListenerWrapper;
.super Ljava/lang/Object;
.source "ActionListenerWrapper.java"


# instance fields
.field private final mListener:Landroid/net/wifi/IActionListener;


# direct methods
.method public constructor <init>(Landroid/net/wifi/IActionListener;)V
    .registers 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/android/server/wifi/util/ActionListenerWrapper;->mListener:Landroid/net/wifi/IActionListener;

    return-void
.end method


# virtual methods
.method public sendFailure(I)V
    .registers 2

    .line 36
    iget-object p0, p0, Lcom/android/server/wifi/util/ActionListenerWrapper;->mListener:Landroid/net/wifi/IActionListener;

    if-eqz p0, :cond_7

    .line 38
    :try_start_4
    invoke-interface {p0, p1}, Landroid/net/wifi/IActionListener;->onFailure(I)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_7

    :catch_7
    :cond_7
    return-void
.end method

.method public sendSuccess()V
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/android/server/wifi/util/ActionListenerWrapper;->mListener:Landroid/net/wifi/IActionListener;

    if-eqz p0, :cond_7

    .line 49
    :try_start_4
    invoke-interface {p0}, Landroid/net/wifi/IActionListener;->onSuccess()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_7

    :catch_7
    :cond_7
    return-void
.end method
