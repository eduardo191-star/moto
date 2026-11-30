.class abstract Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryFactory;
.super Ljava/lang/Object;
.source "ExtensionRegistryFactory.java"


# static fields
.field static final EXTENSION_REGISTRY_CLASS:Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryFactory;->reflectExtensionRegistry()Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryFactory;->EXTENSION_REGISTRY_CLASS:Ljava/lang/Class;

    return-void
.end method

.method public static createEmpty()Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;
    .registers 1

    .line 45
    const-string v0, "getEmptyRegistry"

    invoke-static {v0}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryFactory;->invokeSubclassFactory(Ljava/lang/String;)Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    if-eqz v0, :cond_9

    return-object v0

    .line 47
    :cond_9
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;->EMPTY_REGISTRY_LITE:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;

    return-object v0
.end method

.method private static final invokeSubclassFactory(Ljava/lang/String;)Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;
    .registers 4

    .line 57
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryFactory;->EXTENSION_REGISTRY_CLASS:Ljava/lang/Class;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    const/4 v2, 0x0

    .line 62
    :try_start_7
    new-array v2, v2, [Ljava/lang/Class;

    .line 63
    invoke-virtual {v0, p0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-virtual {p0, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_13} :catch_14

    return-object p0

    :catch_14
    return-object v1
.end method

.method static reflectExtensionRegistry()Ljava/lang/Class;
    .registers 1

    .line 28
    :try_start_0
    const-string v0, "com.android.permission.jarjar.com.google.protobuf.ExtensionRegistry"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    :catch_7
    const/4 v0, 0x0

    return-object v0
.end method
