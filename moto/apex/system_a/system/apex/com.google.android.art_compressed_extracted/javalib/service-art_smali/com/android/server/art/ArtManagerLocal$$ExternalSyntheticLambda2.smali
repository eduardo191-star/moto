.class public final synthetic Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/app/ActivityManager$RunningAppProcessInfo;


# direct methods
.method public synthetic constructor <init>(Landroid/app/ActivityManager$RunningAppProcessInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda2;->f$0:Landroid/app/ActivityManager$RunningAppProcessInfo;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda2;->f$0:Landroid/app/ActivityManager$RunningAppProcessInfo;

    check-cast p1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-static {p0, p1}, Lcom/android/server/art/ArtManagerLocal;->$r8$lambda$vuwVVnemhgJHpiJ6-HcO0ktaoBo(Landroid/app/ActivityManager$RunningAppProcessInfo;Landroid/app/ActivityManager$RunningAppProcessInfo;)Z

    move-result p0

    return p0
.end method
