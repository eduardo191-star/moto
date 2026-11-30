.class Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;
.super Ljava/lang/Object;
.source "ApplicationQosPolicyRequestHandler.java"


# instance fields
.field private mListener:Landroid/net/wifi/IListListener;


# direct methods
.method constructor <init>(Landroid/net/wifi/IListListener;)V
    .registers 2

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;->mListener:Landroid/net/wifi/IListListener;

    return-void
.end method


# virtual methods
.method public sendResult(II)V
    .registers 6

    .line 162
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_6
    if-ge v1, p1, :cond_12

    .line 164
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 166
    :cond_12
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;->sendResult(Ljava/util/List;)V

    return-void
.end method

.method public sendResult(Ljava/util/List;)V
    .registers 4

    .line 145
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;->mListener:Landroid/net/wifi/IListListener;

    if-nez v0, :cond_5

    return-void

    .line 147
    :cond_5
    :try_start_5
    invoke-interface {v0, p1}, Landroid/net/wifi/IListListener;->onResult(Ljava/util/List;)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_8} :catch_9

    goto :goto_1d

    :catch_9
    move-exception p1

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Listener received remote exception "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ApplicationQosPolicyRequestHandler"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1d
    const/4 p1, 0x0

    .line 154
    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;->mListener:Landroid/net/wifi/IListListener;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 171
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;->mListener:Landroid/net/wifi/IListListener;

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_9
    const-string p0, "null"

    return-object p0
.end method
