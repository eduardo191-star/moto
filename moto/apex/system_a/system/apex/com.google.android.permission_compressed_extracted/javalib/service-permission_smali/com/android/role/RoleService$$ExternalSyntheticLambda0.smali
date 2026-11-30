.class public final synthetic Lcom/android/role/RoleService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/role/RoleService;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/role/RoleService;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda0;->f$0:Lcom/android/role/RoleService;

    iput p2, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda0;->f$0:Lcom/android/role/RoleService;

    iget p0, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, p0}, Lcom/android/role/RoleService;->$r8$lambda$PAH6lzjfuReNcyfHpsrmoWJSw4A(Lcom/android/role/RoleService;I)V

    return-void
.end method
