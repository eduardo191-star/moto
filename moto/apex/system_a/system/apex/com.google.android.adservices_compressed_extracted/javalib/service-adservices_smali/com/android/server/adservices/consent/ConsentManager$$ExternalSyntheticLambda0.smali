.class public final synthetic Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdateOperation;


# instance fields
.field public final synthetic f$0:Lcom/android/server/adservices/consent/ConsentManager;

.field public final synthetic f$1:Landroid/app/adservices/consent/ConsentParcel;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/adservices/consent/ConsentManager;Landroid/app/adservices/consent/ConsentParcel;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/adservices/consent/ConsentManager;

    iput-object p2, p0, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda0;->f$1:Landroid/app/adservices/consent/ConsentParcel;

    return-void
.end method


# virtual methods
.method public final apply(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/adservices/consent/ConsentManager;

    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda0;->f$1:Landroid/app/adservices/consent/ConsentParcel;

    invoke-static {v0, p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->$r8$lambda$NGeByati8dfcvKCB6O6PtFaTuZs(Lcom/android/server/adservices/consent/ConsentManager;Landroid/app/adservices/consent/ConsentParcel;Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;)V

    return-void
.end method
