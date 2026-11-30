.class Lcom/android/role/RoleService$Local;
.super Ljava/lang/Object;
.source "RoleService.java"

# interfaces
.implements Lcom/android/role/RoleManagerLocal;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/role/RoleService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Local"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/role/RoleService;


# direct methods
.method private constructor <init>(Lcom/android/role/RoleService;)V
    .registers 2

    .line 1368
    iput-object p1, p0, Lcom/android/role/RoleService$Local;->this$0:Lcom/android/role/RoleService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/role/RoleService;Lcom/android/role/RoleService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/role/RoleService$Local;-><init>(Lcom/android/role/RoleService;)V

    return-void
.end method


# virtual methods
.method public getRolesAndHolders(I)Ljava/util/Map;
    .registers 2

    .line 1374
    iget-object p0, p0, Lcom/android/role/RoleService$Local;->this$0:Lcom/android/role/RoleService;

    .line 1375
    invoke-static {p0, p1}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/role/RoleUserState;->getRolesAndHolders()Landroid/util/ArrayMap;

    move-result-object p0

    return-object p0
.end method
