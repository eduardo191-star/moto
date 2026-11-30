.class Lcom/mediatek/ims/internal/MtkImsManager$2;
.super Lcom/mediatek/ims/internal/IMtkImsRegistrationListener$Stub;
.source "MtkImsManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/ims/internal/MtkImsManager;->hookProprietaryImsListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/ims/internal/MtkImsManager;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/ims/internal/MtkImsManager;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/ims/internal/MtkImsManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2015
    iput-object p1, p0, Lcom/mediatek/ims/internal/MtkImsManager$2;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-direct {p0}, Lcom/mediatek/ims/internal/IMtkImsRegistrationListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onRedirectIncomingCallIndication(I[Ljava/lang/String;)V
    .registers 7
    .param p1, "phoneId"    # I
    .param p2, "info"    # [Ljava/lang/String;

    .line 2034
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$2;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "redirectIncomingCallIndication, phoneId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", info: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$mlog(Lcom/mediatek/ims/internal/MtkImsManager;Ljava/lang/String;)V

    .line 2036
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$2;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-static {v0}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fgetmCallbacks(Lcom/mediatek/ims/internal/MtkImsManager;)Ljava/util/ArrayList;

    move-result-object v0

    monitor-enter v0

    .line 2037
    :try_start_29
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager$2;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-static {v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fgetmCallbacks(Lcom/mediatek/ims/internal/MtkImsManager;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_33
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 2038
    .local v2, "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    instance-of v3, v2, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    if-eqz v3, :cond_49

    .line 2039
    move-object v3, v2

    check-cast v3, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    .line 2040
    invoke-virtual {v3, p1, p2}, Lcom/mediatek/ims/MtkImsConnectionStateListener;->onRedirectIncomingCallInd(I[Ljava/lang/String;)V

    .line 2042
    .end local v2    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    :cond_49
    goto :goto_33

    .line 2043
    :cond_4a
    monitor-exit v0

    .line 2044
    return-void

    .line 2043
    :catchall_4c
    move-exception v1

    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_29 .. :try_end_4e} :catchall_4c

    throw v1
.end method

.method public blacklist onRegistrationErrorCodeIndication(I)V
    .registers 6
    .param p1, "errorCode"    # I

    .line 2048
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$2;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegistrationErrorCodeIndication, errorCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$mlog(Lcom/mediatek/ims/internal/MtkImsManager;Ljava/lang/String;)V

    .line 2049
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$2;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-static {v0}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fgetmCallbacks(Lcom/mediatek/ims/internal/MtkImsManager;)Ljava/util/ArrayList;

    move-result-object v0

    monitor-enter v0

    .line 2050
    :try_start_1f
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager$2;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-static {v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fgetmCallbacks(Lcom/mediatek/ims/internal/MtkImsManager;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_29
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 2051
    .local v2, "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    instance-of v3, v2, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    if-eqz v3, :cond_3f

    .line 2052
    move-object v3, v2

    check-cast v3, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    .line 2053
    invoke-virtual {v3, p1}, Lcom/mediatek/ims/MtkImsConnectionStateListener;->onRegistrationErrorCodeInd(I)V

    .line 2055
    .end local v2    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    :cond_3f
    goto :goto_29

    .line 2056
    :cond_40
    monitor-exit v0

    .line 2057
    return-void

    .line 2056
    :catchall_42
    move-exception v1

    monitor-exit v0
    :try_end_44
    .catchall {:try_start_1f .. :try_end_44} :catchall_42

    throw v1
.end method

.method public blacklist onRegistrationImsStateChanged(I[Landroid/net/Uri;ILandroid/telephony/ims/ImsReasonInfo;)V
    .registers 15
    .param p1, "state"    # I
    .param p2, "uris"    # [Landroid/net/Uri;
    .param p3, "expireTime"    # I
    .param p4, "imsReasonInfo"    # Landroid/telephony/ims/ImsReasonInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2019
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$2;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegistrationImsStateChanged, state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", uri: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", expireTime: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", imsReasonInfo: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$mlog(Lcom/mediatek/ims/internal/MtkImsManager;Ljava/lang/String;)V

    .line 2021
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$2;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-static {v0}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fgetmCallbacks(Lcom/mediatek/ims/internal/MtkImsManager;)Ljava/util/ArrayList;

    move-result-object v0

    monitor-enter v0

    .line 2022
    :try_start_3d
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager$2;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-static {v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fgetmCallbacks(Lcom/mediatek/ims/internal/MtkImsManager;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_47
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_69

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 2023
    .local v2, "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    instance-of v3, v2, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    if-eqz v3, :cond_68

    .line 2024
    move-object v4, v2

    check-cast v4, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    .line 2026
    invoke-virtual {p4}, Landroid/telephony/ims/ImsReasonInfo;->getCode()I

    move-result v8

    invoke-virtual {p4}, Landroid/telephony/ims/ImsReasonInfo;->getExtraMessage()Ljava/lang/String;

    move-result-object v9

    .line 2025
    move v5, p1

    move-object v6, p2

    move v7, p3

    invoke-virtual/range {v4 .. v9}, Lcom/mediatek/ims/MtkImsConnectionStateListener;->onRegistrationImsStateInd(I[Landroid/net/Uri;IILjava/lang/String;)V

    .line 2028
    .end local v2    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    :cond_68
    goto :goto_47

    .line 2029
    :cond_69
    monitor-exit v0

    .line 2030
    return-void

    .line 2029
    :catchall_6b
    move-exception v1

    monitor-exit v0
    :try_end_6d
    .catchall {:try_start_3d .. :try_end_6d} :catchall_6b

    throw v1
.end method
