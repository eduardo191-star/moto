.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;
.super Ljava/lang/Object;
.source "MdnsAdvertiser.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;


# direct methods
.method public static synthetic $r8$lambda$HD3lwmHDKIemdThUBj_X7f9ovYE(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->lambda$onServiceConflict$1(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mcSQx5xYL6lai3Qq9DcHDdbp0ec(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Z
    .registers 3

    .line 256
    invoke-virtual {p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->isProbing(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$txEh94wKoj-Da1LjaoMabK29PdY(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;)Z
    .registers 3

    .line 323
    invoke-virtual {p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->hasRegistration(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$zGMgrzrp5OcKFenlzdY017iSAsM(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)V
    .registers 3

    .line 328
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object p1

    .line 327
    invoke-virtual {p2, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->renameServiceForConflict(ILandroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)V
    .registers 2

    .line 228
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onServiceConflict$1(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)V
    .registers 11

    .line 286
    invoke-virtual {p3, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->maybeRestartProbingForConflict(I)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_2b

    .line 289
    :cond_7
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$misMdnsOffloadEnabled(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 290
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$misMdnsFilterRepliesOffloadEnabled(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Z

    move-result v0

    .line 294
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    if-eqz v0, :cond_22

    const-wide/16 v5, 0x4

    move v3, p1

    move-object v4, p2

    move-object v2, p3

    .line 291
    invoke-static/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$mnotifyOffloadStartOrUpdate(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;J)V

    return-void

    :cond_22
    move v3, p1

    move-object v2, p3

    .line 294
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->getSocketInterfaceName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$mmaybeSendOffloadStop(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Ljava/lang/String;I)V

    :cond_2b
    :goto_2b
    return-void
.end method


# virtual methods
.method public onAllServicesRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V
    .registers 5

    .line 333
    sget-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->DBG:Z

    if-eqz v0, :cond_1b

    .line 334
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onAllServicesRemoved: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 337
    :cond_1b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$mdestroyAdvertiser(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Z)V

    return-void
.end method

.method public onServiceConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;II)V
    .registers 6

    .line 269
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Found conflict, restarted probing for service "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 272
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmRegistrations(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/util/SparseArray;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    if-nez p1, :cond_2e

    return-void

    .line 274
    :cond_2e
    iget-boolean v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mNotifiedRegistrationSuccess:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_46

    const/4 p3, 0x0

    .line 281
    iput-boolean p3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mNotifiedRegistrationSuccess:Z

    .line 282
    iget p3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mConflictAfterProbingCount:I

    add-int/2addr p3, v1

    iput p3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mConflictAfterProbingCount:I

    .line 285
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V

    invoke-static {p3, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$mforAllAdvertisers(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Ljava/util/function/Consumer;)V

    return-void

    :cond_46
    and-int/lit8 v0, p3, 0x1

    if-eqz v0, :cond_51

    .line 305
    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->makeNewServiceInfoForServiceConflict(I)Landroid/net/nsd/NsdServiceInfo;

    move-result-object v0

    .line 304
    invoke-static {p1, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->-$$Nest$mupdateForServiceConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/nsd/NsdServiceInfo;I)V

    :cond_51
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5c

    .line 314
    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->makeNewServiceInfoForHostConflict(I)Landroid/net/nsd/NsdServiceInfo;

    move-result-object p3

    .line 313
    invoke-static {p1, p3, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->-$$Nest$mupdateForHostConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/nsd/NsdServiceInfo;I)V

    .line 319
    :cond_5c
    iget p3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mConflictDuringProbingCount:I

    add-int/2addr p3, v1

    iput p3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mConflictDuringProbingCount:I

    .line 322
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V

    invoke-static {p3, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$mupdateRegistrationUntilNoConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Ljava/util/function/BiPredicate;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V

    .line 327
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    new-instance p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda2;

    invoke-direct {p3, p2, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda2;-><init>(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V

    invoke-static {p0, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$mforAllAdvertisers(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public onServiceProbingSucceeded(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;I)V
    .registers 10

    .line 232
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmRegistrations(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    .line 238
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    if-nez v4, :cond_27

    .line 234
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Register succeeded for unknown registration, serviceId: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    return-void

    .line 238
    :cond_27
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$misMdnsReplyOffloadEnabled(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Z

    move-result v0

    if-eqz v0, :cond_62

    .line 240
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_62

    .line 241
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v0

    .line 242
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$misInOffloadDenyList(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Ljava/lang/String;)Z

    move-result v1

    .line 246
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    if-eqz v1, :cond_64

    .line 243
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Offload denied for service type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    :cond_62
    move v3, p2

    goto :goto_78

    .line 246
    :cond_64
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$misMdnsFilterRepliesOffloadEnabled(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Z

    move-result v0

    if-eqz v0, :cond_6e

    const-wide/16 v0, 0x5

    :goto_6c
    move-wide v5, v0

    goto :goto_71

    :cond_6e
    const-wide/16 v0, 0x1

    goto :goto_6c

    .line 249
    :goto_71
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    move-object v2, p1

    move v3, p2

    invoke-static/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$mnotifyOffloadStartOrUpdate(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;J)V

    .line 256
    :goto_78
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmAllAdvertisers(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/util/ArrayMap;

    move-result-object p1

    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda3;

    invoke-direct {p2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda3;-><init>(I)V

    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$smany(Landroid/util/ArrayMap;Ljava/util/function/BiPredicate;)Z

    move-result p1

    if-eqz p1, :cond_8a

    goto :goto_9e

    .line 260
    :cond_8a
    iget-boolean p1, v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mNotifiedRegistrationSuccess:Z

    if-nez p1, :cond_9e

    .line 261
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;

    move-result-object p0

    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object p1

    invoke-interface {p0, v3, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;->onRegisterServiceSucceeded(ILandroid/net/nsd/NsdServiceInfo;)V

    const/4 p0, 0x1

    .line 262
    iput-boolean p0, v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mNotifiedRegistrationSuccess:Z

    :cond_9e
    :goto_9e
    return-void
.end method
