.class public final synthetic Landroid/net/DnsResolver$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic blacklist f$0:Landroid/net/DnsResolver;


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/net/DnsResolver;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/DnsResolver$$ExternalSyntheticLambda0;->f$0:Landroid/net/DnsResolver;

    return-void
.end method


# virtual methods
.method public final whitelist test-api accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/DnsResolver$$ExternalSyntheticLambda0;->f$0:Landroid/net/DnsResolver;

    check-cast p1, Ljava/io/FileDescriptor;

    invoke-static {v0, p1}, Landroid/net/DnsResolver;->$r8$lambda$uxlCnEhXpK3HFI3QkzHHIkGNRLQ(Landroid/net/DnsResolver;Ljava/io/FileDescriptor;)V

    return-void
.end method
