function initUi()
	app.registerUi({
		menu = "Zoom to Best Fit",
		callback = "zoomToFit",
		accelerator = "<Control>0",
	})

	app.registerUi({
		menu = "Default Tool",
		callback = "defaultTool",
		accelerator = "<Shift>d",
	})

	app.registerUi({
		menu = "Pen",
		callback = "pen",
		accelerator = "<Shift>p",
	})

	app.registerUi({
		menu = "Eraser",
		callback = "eraser",
		accelerator = "<Shift>e",
	})

	app.registerUi({
		menu = "Text",
		callback = "text",
		accelerator = "<Shift>t",
	})

	app.registerUi({
		menu = "Stroke Recognizer",
		callback = "strokeRecognizer",
		accelerator = "<Shift>s",
	})
end

function strokeRecognizer()
	app.uiAction({ action = "ACTION_TOOL_PEN" })
	app.uiAction({
		action = "ACTION_SHAPE_RECOGNIZER",
		enabled = true,
	})
end

function zoomToFit()
	app.uiAction({ action = "ACTION_ZOOM_FIT" })
end

function defaultTool()
	app.uiAction({ action = "ACTION_TOOL_DEFAULT" })
end

function pen()
	app.uiAction({ action = "ACTION_TOOL_PEN" })
	app.uiAction({
		action = "ACTION_SHAPE_RECOGNIZER",
		enabled = false,
	})
end

function eraser()
	app.uiAction({ action = "ACTION_TOOL_ERASER" })
end

function text()
	app.uiAction({ action = "ACTION_TOOL_TEXT" })
end
