.class public final Ljava/lang/invoke/SerializedLambda;
.super Ljava/lang/Object;
.source "SerializedLambda.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final whitelist serialVersionUID:J = 0x6f61d0942c293685L


# instance fields
.field private final blacklist capturedArgs:[Ljava/lang/Object;

.field private final blacklist capturingClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private final blacklist functionalInterfaceClass:Ljava/lang/String;

.field private final blacklist functionalInterfaceMethodName:Ljava/lang/String;

.field private final blacklist functionalInterfaceMethodSignature:Ljava/lang/String;

.field private final blacklist implClass:Ljava/lang/String;

.field private final blacklist implMethodKind:I

.field private final blacklist implMethodName:Ljava/lang/String;

.field private final blacklist implMethodSignature:Ljava/lang/String;

.field private final blacklist instantiatedMethodType:Ljava/lang/String;


# direct methods
.method public constructor greylist-max-r <init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 12
    .param p2, "functionalInterfaceClass"    # Ljava/lang/String;
    .param p3, "functionalInterfaceMethodName"    # Ljava/lang/String;
    .param p4, "functionalInterfaceMethodSignature"    # Ljava/lang/String;
    .param p5, "implMethodKind"    # I
    .param p6, "implClass"    # Ljava/lang/String;
    .param p7, "implMethodName"    # Ljava/lang/String;
    .param p8, "implMethodSignature"    # Ljava/lang/String;
    .param p9, "instantiatedMethodType"    # Ljava/lang/String;
    .param p10, "capturedArgs"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 147
    .local p1, "capturingClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    iput-object p1, p0, Ljava/lang/invoke/SerializedLambda;->capturingClass:Ljava/lang/Class;

    .line 149
    iput-object p2, p0, Ljava/lang/invoke/SerializedLambda;->functionalInterfaceClass:Ljava/lang/String;

    .line 150
    iput-object p3, p0, Ljava/lang/invoke/SerializedLambda;->functionalInterfaceMethodName:Ljava/lang/String;

    .line 151
    iput-object p4, p0, Ljava/lang/invoke/SerializedLambda;->functionalInterfaceMethodSignature:Ljava/lang/String;

    .line 152
    iput p5, p0, Ljava/lang/invoke/SerializedLambda;->implMethodKind:I

    .line 153
    iput-object p6, p0, Ljava/lang/invoke/SerializedLambda;->implClass:Ljava/lang/String;

    .line 154
    iput-object p7, p0, Ljava/lang/invoke/SerializedLambda;->implMethodName:Ljava/lang/String;

    .line 155
    iput-object p8, p0, Ljava/lang/invoke/SerializedLambda;->implMethodSignature:Ljava/lang/String;

    .line 156
    iput-object p9, p0, Ljava/lang/invoke/SerializedLambda;->instantiatedMethodType:Ljava/lang/String;

    .line 157
    invoke-static {p10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p10

    check-cast v0, [Ljava/lang/Object;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    iput-object v0, p0, Ljava/lang/invoke/SerializedLambda;->capturedArgs:[Ljava/lang/Object;

    .line 158
    return-void
.end method

.method private whitelist readResolve()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/ObjectStreamException;
        }
    .end annotation

    .line 291
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method


# virtual methods
.method public greylist getCapturedArg(I)Ljava/lang/Object;
    .registers 3
    .param p1, "i"    # I

    .line 257
    iget-object v0, p0, Ljava/lang/invoke/SerializedLambda;->capturedArgs:[Ljava/lang/Object;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public greylist-max-r getCapturedArgCount()I
    .registers 2

    .line 248
    iget-object v0, p0, Ljava/lang/invoke/SerializedLambda;->capturedArgs:[Ljava/lang/Object;

    array-length v0, v0

    return v0
.end method

.method public greylist-max-r getCapturingClass()Ljava/lang/String;
    .registers 4

    .line 165
    iget-object v0, p0, Ljava/lang/invoke/SerializedLambda;->capturingClass:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    const/16 v2, 0x2f

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public greylist getFunctionalInterfaceClass()Ljava/lang/String;
    .registers 2

    .line 175
    iget-object v0, p0, Ljava/lang/invoke/SerializedLambda;->functionalInterfaceClass:Ljava/lang/String;

    return-object v0
.end method

.method public greylist getFunctionalInterfaceMethodName()Ljava/lang/String;
    .registers 2

    .line 184
    iget-object v0, p0, Ljava/lang/invoke/SerializedLambda;->functionalInterfaceMethodName:Ljava/lang/String;

    return-object v0
.end method

.method public greylist getFunctionalInterfaceMethodSignature()Ljava/lang/String;
    .registers 2

    .line 194
    iget-object v0, p0, Ljava/lang/invoke/SerializedLambda;->functionalInterfaceMethodSignature:Ljava/lang/String;

    return-object v0
.end method

.method public greylist getImplClass()Ljava/lang/String;
    .registers 2

    .line 204
    iget-object v0, p0, Ljava/lang/invoke/SerializedLambda;->implClass:Ljava/lang/String;

    return-object v0
.end method

.method public greylist getImplMethodKind()I
    .registers 2

    .line 229
    iget v0, p0, Ljava/lang/invoke/SerializedLambda;->implMethodKind:I

    return v0
.end method

.method public greylist getImplMethodName()Ljava/lang/String;
    .registers 2

    .line 212
    iget-object v0, p0, Ljava/lang/invoke/SerializedLambda;->implMethodName:Ljava/lang/String;

    return-object v0
.end method

.method public greylist getImplMethodSignature()Ljava/lang/String;
    .registers 2

    .line 220
    iget-object v0, p0, Ljava/lang/invoke/SerializedLambda;->implMethodSignature:Ljava/lang/String;

    return-object v0
.end method

.method public final greylist-max-r getInstantiatedMethodType()Ljava/lang/String;
    .registers 2

    .line 240
    iget-object v0, p0, Ljava/lang/invoke/SerializedLambda;->instantiatedMethodType:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 18

    .line 296
    move-object/from16 v0, p0

    iget v1, v0, Ljava/lang/invoke/SerializedLambda;->implMethodKind:I

    invoke-static {v1}, Ljava/lang/invoke/MethodHandleInfo;->referenceKindToString(I)Ljava/lang/String;

    move-result-object v9

    .line 297
    .local v9, "implKind":Ljava/lang/String;
    iget-object v3, v0, Ljava/lang/invoke/SerializedLambda;->capturingClass:Ljava/lang/Class;

    iget-object v5, v0, Ljava/lang/invoke/SerializedLambda;->functionalInterfaceClass:Ljava/lang/String;

    iget-object v6, v0, Ljava/lang/invoke/SerializedLambda;->functionalInterfaceMethodName:Ljava/lang/String;

    iget-object v7, v0, Ljava/lang/invoke/SerializedLambda;->functionalInterfaceMethodSignature:Ljava/lang/String;

    iget-object v10, v0, Ljava/lang/invoke/SerializedLambda;->implClass:Ljava/lang/String;

    iget-object v11, v0, Ljava/lang/invoke/SerializedLambda;->implMethodName:Ljava/lang/String;

    iget-object v12, v0, Ljava/lang/invoke/SerializedLambda;->implMethodSignature:Ljava/lang/String;

    iget-object v14, v0, Ljava/lang/invoke/SerializedLambda;->instantiatedMethodType:Ljava/lang/String;

    iget-object v1, v0, Ljava/lang/invoke/SerializedLambda;->capturedArgs:[Ljava/lang/Object;

    array-length v1, v1

    .line 307
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const-string v2, "capturingClass"

    const-string v4, "functionalInterfaceMethod"

    const-string v8, "implementation"

    const-string v13, "instantiatedMethodType"

    const-string v15, "numCaptured"

    filled-new-array/range {v2 .. v16}, [Ljava/lang/Object;

    move-result-object v1

    .line 297
    const-string v2, "SerializedLambda[%s=%s, %s=%s.%s:%s, %s=%s %s.%s:%s, %s=%s, %s=%d]"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
