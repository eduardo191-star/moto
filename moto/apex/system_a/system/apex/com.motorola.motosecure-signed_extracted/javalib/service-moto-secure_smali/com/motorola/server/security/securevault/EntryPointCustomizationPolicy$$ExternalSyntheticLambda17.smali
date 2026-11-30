.class public final synthetic Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;


# instance fields
.field public final synthetic f$0:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Landroid/net/Uri;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda17;->f$0:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final call(Landroid/content/Context;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda17;->f$0:Landroid/net/Uri;

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->$r8$lambda$oa1qeKdHk7Tl-g7ikF5hlV_YIy0(Landroid/net/Uri;Landroid/content/Context;)V

    return-void
.end method
