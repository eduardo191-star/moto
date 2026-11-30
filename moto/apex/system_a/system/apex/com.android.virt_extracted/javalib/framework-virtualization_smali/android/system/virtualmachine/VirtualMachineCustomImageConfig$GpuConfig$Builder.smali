.class public Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;
.super Ljava/lang/Object;
.source "VirtualMachineCustomImageConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private blacklist backend:Ljava/lang/String;

.field private blacklist contextTypes:[Ljava/lang/String;

.field private blacklist pciAddress:Ljava/lang/String;

.field private blacklist rendererFeatures:Ljava/lang/String;

.field private blacklist rendererUseEgl:Z

.field private blacklist rendererUseGles:Z

.field private blacklist rendererUseGlx:Z

.field private blacklist rendererUseSurfaceless:Z

.field private blacklist rendererUseVulkan:Z


# direct methods
.method public constructor blacklist <init>()V
    .registers 3

    .line 609
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 602
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseEgl:Z

    .line 603
    iput-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseGles:Z

    .line 604
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseGlx:Z

    .line 605
    iput-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseSurfaceless:Z

    .line 606
    iput-boolean v1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseVulkan:Z

    .line 609
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;
    .registers 13

    .line 667
    new-instance v11, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;

    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->backend:Ljava/lang/String;

    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->contextTypes:[Ljava/lang/String;

    iget-object v3, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->pciAddress:Ljava/lang/String;

    iget-object v4, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererFeatures:Ljava/lang/String;

    iget-boolean v5, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseEgl:Z

    iget-boolean v6, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseGles:Z

    iget-boolean v7, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseGlx:Z

    iget-boolean v8, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseSurfaceless:Z

    iget-boolean v9, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseVulkan:Z

    const/4 v10, 0x0

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig;-><init>(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZZZLandroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig-IA;)V

    return-object v11
.end method

.method public blacklist setBackend(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;
    .registers 2
    .param p1, "backend"    # Ljava/lang/String;

    .line 613
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->backend:Ljava/lang/String;

    .line 614
    return-object p0
.end method

.method public blacklist setContextTypes([Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;
    .registers 2
    .param p1, "contextTypes"    # [Ljava/lang/String;

    .line 619
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->contextTypes:[Ljava/lang/String;

    .line 620
    return-object p0
.end method

.method public blacklist setPciAddress(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;
    .registers 2
    .param p1, "pciAddress"    # Ljava/lang/String;

    .line 625
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->pciAddress:Ljava/lang/String;

    .line 626
    return-object p0
.end method

.method public blacklist setRendererFeatures(Ljava/lang/String;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;
    .registers 2
    .param p1, "rendererFeatures"    # Ljava/lang/String;

    .line 631
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererFeatures:Ljava/lang/String;

    .line 632
    return-object p0
.end method

.method public blacklist setRendererUseEgl(Ljava/lang/Boolean;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;
    .registers 3
    .param p1, "rendererUseEgl"    # Ljava/lang/Boolean;

    .line 637
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseEgl:Z

    .line 638
    return-object p0
.end method

.method public blacklist setRendererUseGles(Ljava/lang/Boolean;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;
    .registers 3
    .param p1, "rendererUseGles"    # Ljava/lang/Boolean;

    .line 643
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseGles:Z

    .line 644
    return-object p0
.end method

.method public blacklist setRendererUseGlx(Ljava/lang/Boolean;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;
    .registers 3
    .param p1, "rendererUseGlx"    # Ljava/lang/Boolean;

    .line 649
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseGlx:Z

    .line 650
    return-object p0
.end method

.method public blacklist setRendererUseSurfaceless(Ljava/lang/Boolean;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;
    .registers 3
    .param p1, "rendererUseSurfaceless"    # Ljava/lang/Boolean;

    .line 655
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseSurfaceless:Z

    .line 656
    return-object p0
.end method

.method public blacklist setRendererUseVulkan(Ljava/lang/Boolean;)Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;
    .registers 3
    .param p1, "rendererUseVulkan"    # Ljava/lang/Boolean;

    .line 661
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Landroid/system/virtualmachine/VirtualMachineCustomImageConfig$GpuConfig$Builder;->rendererUseVulkan:Z

    .line 662
    return-object p0
.end method
