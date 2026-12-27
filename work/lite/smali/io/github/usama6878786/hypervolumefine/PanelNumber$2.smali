.class Lio/github/usama6878786/hypervolumefine/PanelNumber$2;
.super Ljava/lang/Object;
.source "PanelNumber.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/usama6878786/hypervolumefine/PanelNumber;->onVolumePanelAdded(Landroid/view/View;)V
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

    .line 180
    iput-object p1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$2;->this$0:Lio/github/usama6878786/hypervolumefine/PanelNumber;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 184
    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 185
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$2;->this$0:Lio/github/usama6878786/hypervolumefine/PanelNumber;

    invoke-static {v0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->-$$Nest$fgetdecor(Lio/github/usama6878786/hypervolumefine/PanelNumber;)Landroid/view/View;

    move-result-object v0

    if-ne v0, p1, :cond_0

    .line 186
    iget-object p1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$2;->this$0:Lio/github/usama6878786/hypervolumefine/PanelNumber;

    invoke-static {p1}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->-$$Nest$mclearPanel(Lio/github/usama6878786/hypervolumefine/PanelNumber;)V

    :cond_0
    return-void
.end method
