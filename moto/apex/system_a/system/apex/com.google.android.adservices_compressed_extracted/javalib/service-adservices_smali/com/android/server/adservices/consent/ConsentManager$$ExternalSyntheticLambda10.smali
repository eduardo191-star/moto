.class public final synthetic Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda10;->f$0:Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;

    iput-object p2, p0, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda10;->f$0:Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;

    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    check-cast p1, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    invoke-static {v0, p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->$r8$lambda$MKrgVgQzmBy9oLmjn0xtQk6Gg4w(Lcom/android/adservices/shared/storage/AtomicFileDatastore$BatchUpdater;Ljava/lang/String;Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;)V

    return-void
.end method
