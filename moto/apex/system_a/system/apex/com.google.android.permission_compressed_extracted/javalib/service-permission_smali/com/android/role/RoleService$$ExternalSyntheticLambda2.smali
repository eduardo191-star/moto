.class public final synthetic Lcom/android/role/RoleService$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/role/RoleService;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/role/RoleService;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda2;->f$0:Lcom/android/role/RoleService;

    iput-object p2, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda2;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda2;->f$0:Lcom/android/role/RoleService;

    iget-object v1, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget p0, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda2;->f$2:I

    invoke-static {v0, v1, p0}, Lcom/android/role/RoleService;->$r8$lambda$YsuVG-Ll3jVwrjf40poDXWVnguc(Lcom/android/role/RoleService;Ljava/lang/String;I)V

    return-void
.end method
