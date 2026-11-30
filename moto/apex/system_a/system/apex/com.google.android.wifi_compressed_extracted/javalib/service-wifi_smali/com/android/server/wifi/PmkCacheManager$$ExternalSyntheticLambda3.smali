.class public final synthetic Lcom/android/server/wifi/PmkCacheManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/net/MacAddress;


# direct methods
.method public synthetic constructor <init>(Landroid/net/MacAddress;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/PmkCacheManager$$ExternalSyntheticLambda3;->f$0:Landroid/net/MacAddress;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/PmkCacheManager$$ExternalSyntheticLambda3;->f$0:Landroid/net/MacAddress;

    check-cast p1, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;

    invoke-static {p0, p1}, Lcom/android/server/wifi/PmkCacheManager;->$r8$lambda$rH0P-qNMu3Df9ljZEYf0ufv8Fu8(Landroid/net/MacAddress;Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;)Z

    move-result p0

    return p0
.end method
