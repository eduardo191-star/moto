.class public Lcom/motorola/android/enterprise/PolicyKeysReflection;
.super Ljava/lang/Object;
.source "PolicyKeysReflection.java"


# static fields
.field private static final POLICY_KEYS_CLASS:Ljava/lang/String; = "com.motorola.internal.enterprise.policytemplate.data.PolicyKeys"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getPolicyKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "constantPolicyName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 26
    :try_start_0
    const-string v0, "com.motorola.internal.enterprise.policytemplate.data.PolicyKeys"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 28
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0, p0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_11
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_11} :catch_1b
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_11} :catch_12
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_11} :catch_12

    return-object v1

    .line 31
    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_12
    move-exception v0

    .line 32
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    new-instance v1, Lcom/motorola/android/enterprise/ApiUnavailableException;

    const-string v2, "Attribute in PolicyKeys not added correctly"

    invoke-direct {v1, v2}, Lcom/motorola/android/enterprise/ApiUnavailableException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 29
    .end local v0    # "e":Ljava/lang/ReflectiveOperationException;
    :catch_1b
    move-exception v0

    .line 30
    .local v0, "e":Ljava/lang/ClassNotFoundException;
    new-instance v1, Lcom/motorola/android/enterprise/ApiUnavailableException;

    const-string v2, "PolicyKeys not founded"

    invoke-direct {v1, v2}, Lcom/motorola/android/enterprise/ApiUnavailableException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
