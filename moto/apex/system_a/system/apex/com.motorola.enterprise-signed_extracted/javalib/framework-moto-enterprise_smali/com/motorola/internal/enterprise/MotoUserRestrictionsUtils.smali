.class public final Lcom/motorola/internal/enterprise/MotoUserRestrictionsUtils;
.super Ljava/lang/Object;
.source "MotoUserRestrictionsUtils.java"


# static fields
.field private static final blacklist DEVICE_OWNER_RESTRICTIONS_BY_MOTO:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist PROFILE_OWNER_ORGANIZATION_OWNED_GLOBAL_RESTRICTIONS_BY_MOTO:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist PROFILE_OWNER_ORGANIZATION_OWNED_LOCAL_RESTRICTIONS_BY_MOTO:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 7

    .line 19
    new-instance v0, Ljava/util/HashSet;

    const-string v5, "no_factory_reset"

    const-string v6, "no_safe_boot"

    const-string v1, "no_airplane_mode"

    const-string v2, "no_bluetooth_sharing"

    const-string v3, "no_change_wifi_state"

    const-string v4, "no_debugging_features"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    .line 20
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/motorola/internal/enterprise/MotoUserRestrictionsUtils;->DEVICE_OWNER_RESTRICTIONS_BY_MOTO:Ljava/util/Set;

    .line 33
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "no_change_wifi_state"

    const-string v2, "no_factory_reset"

    const-string v3, "no_airplane_mode"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 34
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/motorola/internal/enterprise/MotoUserRestrictionsUtils;->PROFILE_OWNER_ORGANIZATION_OWNED_GLOBAL_RESTRICTIONS_BY_MOTO:Ljava/util/Set;

    .line 44
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "no_debugging_features"

    const-string v2, "no_safe_boot"

    const-string v3, "no_bluetooth_sharing"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 45
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/motorola/internal/enterprise/MotoUserRestrictionsUtils;->PROFILE_OWNER_ORGANIZATION_OWNED_LOCAL_RESTRICTIONS_BY_MOTO:Ljava/util/Set;

    return-void
.end method

.method public constructor whitelist <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static whitelist canDeviceOwnerChangeByMoto(Ljava/lang/String;)Z
    .registers 2

    .line 55
    sget-object v0, Lcom/motorola/internal/enterprise/MotoUserRestrictionsUtils;->DEVICE_OWNER_RESTRICTIONS_BY_MOTO:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static whitelist canProfileOwnerOfOrganizationOwnedDeviceChangeByMoto(Ljava/lang/String;)Z
    .registers 2

    .line 63
    sget-object v0, Lcom/motorola/internal/enterprise/MotoUserRestrictionsUtils;->PROFILE_OWNER_ORGANIZATION_OWNED_GLOBAL_RESTRICTIONS_BY_MOTO:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    sget-object v0, Lcom/motorola/internal/enterprise/MotoUserRestrictionsUtils;->PROFILE_OWNER_ORGANIZATION_OWNED_LOCAL_RESTRICTIONS_BY_MOTO:Ljava/util/Set;

    .line 64
    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method
