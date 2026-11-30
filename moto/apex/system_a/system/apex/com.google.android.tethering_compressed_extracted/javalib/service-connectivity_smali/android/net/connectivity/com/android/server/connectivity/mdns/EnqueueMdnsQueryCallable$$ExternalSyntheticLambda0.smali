.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->$r8$lambda$_dzAxeBoNfUCkC9078I7xg7aV-k(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;)Z

    move-result p0

    return p0
.end method
