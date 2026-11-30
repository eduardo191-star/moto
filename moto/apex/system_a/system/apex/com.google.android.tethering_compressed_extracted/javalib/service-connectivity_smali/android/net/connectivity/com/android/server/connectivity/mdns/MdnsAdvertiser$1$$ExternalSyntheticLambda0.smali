.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;

    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda0;->f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda0;->f$1:I

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1$$ExternalSyntheticLambda0;->f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-static {v0, v1, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;->$r8$lambda$HD3lwmHDKIemdThUBj_X7f9ovYE(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)V

    return-void
.end method
