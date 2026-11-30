.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

.field public final synthetic f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda1;->f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda1;->f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda1;->f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda1;->f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    invoke-static {v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->$r8$lambda$TU0F1Hxr0y1o9b6dSyYX19Zn6mA(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V

    return-void
.end method
