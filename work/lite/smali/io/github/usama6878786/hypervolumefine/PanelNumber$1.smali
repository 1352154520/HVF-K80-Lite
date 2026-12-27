.class Lio/github/usama6878786/hypervolumefine/PanelNumber$1;
.super Ljava/lang/Object;
.source "PanelNumber.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/usama6878786/hypervolumefine/PanelNumber;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/usama6878786/hypervolumefine/PanelNumber;


# direct methods
.method constructor <init>(Lio/github/usama6878786/hypervolumefine/PanelNumber;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$1;->this$0:Lio/github/usama6878786/hypervolumefine/PanelNumber;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 57
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$1;->this$0:Lio/github/usama6878786/hypervolumefine/PanelNumber;

    invoke-static {v0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->-$$Nest$fgetdecor(Lio/github/usama6878786/hypervolumefine/PanelNumber;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$1;->this$0:Lio/github/usama6878786/hypervolumefine/PanelNumber;

    invoke-static {v0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->-$$Nest$fgetdecor(Lio/github/usama6878786/hypervolumefine/PanelNumber;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$1;->this$0:Lio/github/usama6878786/hypervolumefine/PanelNumber;

    invoke-static {v0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->-$$Nest$mrefreshNumber(Lio/github/usama6878786/hypervolumefine/PanelNumber;)V

    .line 61
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$1;->this$0:Lio/github/usama6878786/hypervolumefine/PanelNumber;

    invoke-static {v0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->-$$Nest$mrefreshDragHaptic(Lio/github/usama6878786/hypervolumefine/PanelNumber;)V

    .line 62
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$1;->this$0:Lio/github/usama6878786/hypervolumefine/PanelNumber;

    invoke-static {v0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->-$$Nest$fgethandler(Lio/github/usama6878786/hypervolumefine/PanelNumber;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x50

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method
