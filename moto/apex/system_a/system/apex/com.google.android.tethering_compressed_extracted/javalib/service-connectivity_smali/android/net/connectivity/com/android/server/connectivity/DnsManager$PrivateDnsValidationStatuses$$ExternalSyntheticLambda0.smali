.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Landroid/net/LinkProperties;


# direct methods
.method public synthetic constructor <init>(Landroid/net/LinkProperties;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$$ExternalSyntheticLambda0;->f$0:Landroid/net/LinkProperties;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$$ExternalSyntheticLambda0;->f$0:Landroid/net/LinkProperties;

    check-cast p1, Landroid/util/Pair;

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;->$r8$lambda$zDU-RNBBH0EStauRZPq9r_Jlutc(Landroid/net/LinkProperties;Landroid/util/Pair;Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;)V

    return-void
.end method
