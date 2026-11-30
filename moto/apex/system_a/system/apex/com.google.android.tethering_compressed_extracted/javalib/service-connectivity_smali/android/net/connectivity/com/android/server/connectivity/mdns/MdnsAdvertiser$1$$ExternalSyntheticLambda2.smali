.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;


# direct methods
.method public synthetic constructor <init>(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda2;->f$0:I

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda2;->f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda2;->f$0:I

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda2;->f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->$r8$lambda$zGMgrzrp5OcKFenlzdY017iSAsM(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)V

    return-void
.end method
