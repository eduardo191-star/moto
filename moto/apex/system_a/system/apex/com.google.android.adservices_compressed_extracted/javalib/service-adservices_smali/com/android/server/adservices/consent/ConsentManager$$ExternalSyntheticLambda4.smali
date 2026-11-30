.class public final synthetic Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdateOperation;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda4;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda4;->f$0:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->$r8$lambda$8wEvT_03u6DauOc_yMwX8DTWVUw(Ljava/lang/String;Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;)V

    return-void
.end method
