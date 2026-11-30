.class public final synthetic Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbConfigStore$StoreFile;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/uwb/UwbConfigStore$StoreFile;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/uwb/UwbConfigStore$StoreFile;

    check-cast p1, Lcom/android/server/uwb/UwbConfigStore$StoreData;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbConfigStore;->$r8$lambda$tzi41ez3KR5NyrmhMqOZhAuO7Fo(Lcom/android/server/uwb/UwbConfigStore$StoreFile;Lcom/android/server/uwb/UwbConfigStore$StoreData;)Z

    move-result p0

    return p0
.end method
