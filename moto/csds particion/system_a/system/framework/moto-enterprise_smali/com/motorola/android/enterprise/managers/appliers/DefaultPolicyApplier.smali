.class public Lcom/motorola/android/enterprise/managers/appliers/DefaultPolicyApplier;
.super Lcom/motorola/android/enterprise/managers/appliers/PolicyApplier;
.source "DefaultPolicyApplier.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    const-class v0, Lcom/motorola/android/enterprise/managers/appliers/DefaultPolicyApplier;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/android/enterprise/managers/appliers/DefaultPolicyApplier;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V
    .registers 2
    .param p1, "service"    # Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    .line 31
    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/appliers/PolicyApplier;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    .line 32
    return-void
.end method

.method private buildPolicyArgsHandleBuilder([Ljava/lang/Object;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    .registers 7
    .param p1, "args"    # [Ljava/lang/Object;

    .line 53
    new-instance v0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    invoke-direct {v0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;-><init>()V

    .line 54
    .local v0, "builder":Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    array-length v1, p1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_97

    aget-object v3, p1, v2

    .line 55
    .local v3, "arg":Ljava/lang/Object;
    instance-of v4, v3, Ljava/lang/Boolean;

    if-eqz v4, :cond_1b

    .line 56
    move-object v4, v3

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-virtual {v0, v4}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue(Z)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    goto/16 :goto_93

    .line 57
    :cond_1b
    instance-of v4, v3, Ljava/lang/Integer;

    if-eqz v4, :cond_2b

    .line 58
    move-object v4, v3

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue(I)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    goto/16 :goto_93

    .line 59
    :cond_2b
    instance-of v4, v3, Landroid/os/Bundle;

    if-eqz v4, :cond_36

    .line 60
    move-object v4, v3

    check-cast v4, Landroid/os/Bundle;

    invoke-virtual {v0, v4}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    goto :goto_93

    .line 61
    :cond_36
    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_41

    .line 62
    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue(Ljava/lang/String;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    goto :goto_93

    .line 63
    :cond_41
    instance-of v4, v3, [Ljava/lang/Integer;

    if-eqz v4, :cond_50

    .line 64
    move-object v4, v3

    check-cast v4, [Ljava/lang/Object;

    invoke-direct {p0, v4}, Lcom/motorola/android/enterprise/managers/appliers/DefaultPolicyApplier;->convertObjectToIntArray([Ljava/lang/Object;)[I

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue([I)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    goto :goto_93

    .line 65
    :cond_50
    instance-of v4, v3, [Ljava/lang/String;

    if-eqz v4, :cond_5b

    .line 66
    move-object v4, v3

    check-cast v4, [Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue([Ljava/lang/String;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    goto :goto_93

    .line 67
    :cond_5b
    instance-of v4, v3, [Ljava/lang/Byte;

    if-eqz v4, :cond_6a

    .line 68
    move-object v4, v3

    check-cast v4, [Ljava/lang/Object;

    invoke-direct {p0, v4}, Lcom/motorola/android/enterprise/managers/appliers/DefaultPolicyApplier;->convertObjectToByteArray([Ljava/lang/Object;)[B

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue([B)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    goto :goto_93

    .line 69
    :cond_6a
    instance-of v4, v3, Ljava/util/ArrayList;

    if-eqz v4, :cond_7e

    move-object v4, v3

    check-cast v4, Ljava/util/ArrayList;

    invoke-direct {p0, v4}, Lcom/motorola/android/enterprise/managers/appliers/DefaultPolicyApplier;->isStringArrayList(Ljava/util/ArrayList;)Z

    move-result v4

    if-eqz v4, :cond_7e

    .line 70
    move-object v4, v3

    check-cast v4, Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue(Ljava/util/ArrayList;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    goto :goto_93

    .line 71
    :cond_7e
    instance-of v4, v3, Landroid/os/Parcelable;

    if-eqz v4, :cond_89

    .line 72
    move-object v4, v3

    check-cast v4, Landroid/os/Parcelable;

    invoke-virtual {v0, v4}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue(Landroid/os/Parcelable;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    goto :goto_93

    .line 73
    :cond_89
    instance-of v4, v3, [Landroid/os/Parcelable;

    if-eqz v4, :cond_93

    .line 74
    move-object v4, v3

    check-cast v4, [Landroid/os/Parcelable;

    invoke-virtual {v0, v4}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue([Landroid/os/Parcelable;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    .line 54
    .end local v3    # "arg":Ljava/lang/Object;
    :cond_93
    :goto_93
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_7

    .line 77
    :cond_97
    return-object v0
.end method

.method private convertObjectToByteArray([Ljava/lang/Object;)[B
    .registers 5
    .param p1, "arg"    # [Ljava/lang/Object;

    .line 89
    array-length v0, p1

    new-array v0, v0, [B

    .line 90
    .local v0, "newArray":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_4
    array-length v2, p1

    if-ge v1, v2, :cond_14

    .line 91
    aget-object v2, p1, v1

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    aput-byte v2, v0, v1

    .line 90
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 93
    .end local v1    # "i":I
    :cond_14
    return-object v0
.end method

.method private convertObjectToIntArray([Ljava/lang/Object;)[I
    .registers 5
    .param p1, "arg"    # [Ljava/lang/Object;

    .line 81
    array-length v0, p1

    new-array v0, v0, [I

    .line 82
    .local v0, "newArray":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_4
    array-length v2, p1

    if-ge v1, v2, :cond_14

    .line 83
    aget-object v2, p1, v1

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    .line 82
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 85
    .end local v1    # "i":I
    :cond_14
    return-object v0
.end method

.method private isStringArrayList(Ljava/util/ArrayList;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "*>;)Z"
        }
    .end annotation

    .line 97
    .local p1, "arg":Ljava/util/ArrayList;, "Ljava/util/ArrayList<*>;"
    const/4 v0, 0x0

    if-eqz p1, :cond_12

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_12

    const/4 v0, 0x1

    :cond_12
    return v0
.end method


# virtual methods
.method public varargs applyPolicy(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 7
    .param p1, "policyKey"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 41
    invoke-static {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->createPolicyParam(Ljava/lang/String;)Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;

    move-result-object v0

    .line 43
    .local v0, "policy":Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;
    :try_start_4
    invoke-direct {p0, p2}, Lcom/motorola/android/enterprise/managers/appliers/DefaultPolicyApplier;->buildPolicyArgsHandleBuilder([Ljava/lang/Object;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    move-result-object v1

    .line 44
    .local v1, "builder":Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->exportPolicyArgs()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->putPolicyArgs(Landroid/os/Bundle;)V

    .line 45
    iget-object v2, p0, Lcom/motorola/android/enterprise/managers/appliers/DefaultPolicyApplier;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->exportPolicyParam()Landroid/os/Bundle;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setPolicy(Landroid/os/Bundle;)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_18} :catch_1a

    .line 49
    .end local v1    # "builder":Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    nop

    .line 50
    return-void

    .line 46
    :catch_1a
    move-exception v1

    .line 47
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/motorola/android/enterprise/managers/appliers/DefaultPolicyApplier;->TAG:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Error in applyPolicy"

    invoke-direct {v2, v3, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method
