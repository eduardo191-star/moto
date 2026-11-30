.class public final synthetic Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/content/AttributionSource;


# direct methods
.method public synthetic constructor <init>(Landroid/content/AttributionSource;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda8;->f$0:Landroid/content/AttributionSource;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda8;->f$0:Landroid/content/AttributionSource;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->$r8$lambda$kG1Bi2cXIdpQipQvhrCKBYcoqZs(Landroid/content/AttributionSource;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z

    move-result p0

    return p0
.end method
