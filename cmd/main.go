package main

import (
	"fyne.io/fyne/v2"
	"fyne.io/fyne/v2/app"
	"fyne.io/fyne/v2/widget"
	"github.com/BrunoPessoa097/sure-video/internal/util"
)

func main() {
	a := app.New()
	w := a.NewWindow("Sure Video")

	w.SetContent(widget.NewLabel("Hello World!"))
	w.Resize(fyne.NewSize(float32(util.Width), float32(util.Height)))
	w.ShowAndRun()
}
