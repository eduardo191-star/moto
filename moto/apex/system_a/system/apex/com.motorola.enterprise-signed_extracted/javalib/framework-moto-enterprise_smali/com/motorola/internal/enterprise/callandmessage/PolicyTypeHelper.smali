.class public Lcom/motorola/internal/enterprise/callandmessage/PolicyTypeHelper;
.super Ljava/lang/Object;
.source "PolicyTypeHelper.java"


# static fields
.field private static final blacklist INVALID_METHOD:I

.field private static final blacklist mPolicyTypeMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 19
    new-instance v0, Lcom/motorola/internal/enterprise/callandmessage/PolicyTypeHelper$1;

    invoke-direct {v0}, Lcom/motorola/internal/enterprise/callandmessage/PolicyTypeHelper$1;-><init>()V

    sput-object v0, Lcom/motorola/internal/enterprise/callandmessage/PolicyTypeHelper;->mPolicyTypeMap:Ljava/util/HashMap;

    return-void
.end method

.method public constructor whitelist <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static whitelist getPolicyType(Ljava/lang/String;)I
    .registers 3

    .line 28
    sget-object v0, Lcom/motorola/internal/enterprise/callandmessage/PolicyTypeHelper;->mPolicyTypeMap:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 29
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method
