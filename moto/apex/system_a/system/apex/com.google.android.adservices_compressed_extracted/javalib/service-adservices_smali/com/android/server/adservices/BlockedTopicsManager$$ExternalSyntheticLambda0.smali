.class public final synthetic Lcom/android/server/adservices/BlockedTopicsManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/adservices/BlockedTopicsManager;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/adservices/BlockedTopicsManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/adservices/BlockedTopicsManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/adservices/BlockedTopicsManager;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/adservices/BlockedTopicsManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/adservices/BlockedTopicsManager;

    check-cast p1, Landroid/app/adservices/topics/TopicParcel;

    invoke-static {p0, p1}, Lcom/android/server/adservices/BlockedTopicsManager;->$r8$lambda$SW55hN_MLLrSssEcLJ5guvROfqc(Lcom/android/server/adservices/BlockedTopicsManager;Landroid/app/adservices/topics/TopicParcel;)Landroid/adservices/topics/Topic;

    move-result-object p0

    return-object p0
.end method
