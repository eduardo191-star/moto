.class Lcom/android/role/controller/model/RoleParser$1;
.super Ljava/lang/Object;
.source "RoleParser.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/role/controller/model/RoleParser;->getAttributeMethodValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/Class;Ljava/util/function/Supplier;Ljava/lang/String;)Ljava/util/function/Supplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/role/controller/model/RoleParser;

.field final synthetic val$fallbackValue:Ljava/util/function/Supplier;

.field final synthetic val$method:Ljava/lang/reflect/Method;

.field final synthetic val$methodValue:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$negated:Z

.field final synthetic val$tagName:Ljava/lang/String;

.field final synthetic val$value:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/role/controller/model/RoleParser;Ljava/lang/reflect/Method;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Supplier;Ljava/lang/String;)V
    .registers 9

    .line 1225
    iput-object p1, p0, Lcom/android/role/controller/model/RoleParser$1;->this$0:Lcom/android/role/controller/model/RoleParser;

    iput-object p2, p0, Lcom/android/role/controller/model/RoleParser$1;->val$method:Ljava/lang/reflect/Method;

    iput-boolean p3, p0, Lcom/android/role/controller/model/RoleParser$1;->val$negated:Z

    iput-object p4, p0, Lcom/android/role/controller/model/RoleParser$1;->val$methodValue:Ljava/lang/String;

    iput-object p5, p0, Lcom/android/role/controller/model/RoleParser$1;->val$name:Ljava/lang/String;

    iput-object p6, p0, Lcom/android/role/controller/model/RoleParser$1;->val$tagName:Ljava/lang/String;

    iput-object p7, p0, Lcom/android/role/controller/model/RoleParser$1;->val$fallbackValue:Ljava/util/function/Supplier;

    iput-object p8, p0, Lcom/android/role/controller/model/RoleParser$1;->val$value:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .registers 5

    .line 1230
    :try_start_0
    iget-object v0, p0, Lcom/android/role/controller/model/RoleParser$1;->val$method:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1232
    iget-boolean v1, p0, Lcom/android/role/controller/model/RoleParser$1;->val$negated:Z

    if-eqz v1, :cond_1a

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_17} :catch_18

    return-object p0

    :catch_18
    move-exception v0

    goto :goto_1b

    :cond_1a
    return-object v0

    .line 1234
    :goto_1b
    iget-object v1, p0, Lcom/android/role/controller/model/RoleParser$1;->this$0:Lcom/android/role/controller/model/RoleParser;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to invoke method \""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/role/controller/model/RoleParser$1;->val$methodValue:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\" for \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/role/controller/model/RoleParser$1;->val$name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\" on <"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/role/controller/model/RoleParser$1;->val$tagName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ">"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/android/role/controller/model/RoleParser;->-$$Nest$mthrowOrLogMessage(Lcom/android/role/controller/model/RoleParser;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1236
    iget-object p0, p0, Lcom/android/role/controller/model/RoleParser$1;->val$fallbackValue:Ljava/util/function/Supplier;

    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1241
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Method{value="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/role/controller/model/RoleParser$1;->val$value:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
