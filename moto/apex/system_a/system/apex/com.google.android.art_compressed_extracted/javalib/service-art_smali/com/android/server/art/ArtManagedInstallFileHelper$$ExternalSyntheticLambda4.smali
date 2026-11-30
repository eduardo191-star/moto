.class public final synthetic Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;

    check-cast p1, Ljava/io/File;

    invoke-virtual {p0, p1}, Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;->isFile(Ljava/io/File;)Z

    move-result p0

    return p0
.end method
