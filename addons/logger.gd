extends Node

func info(msg, source = ""):
	print("[INFO]", format_source(source), msg)

func warn(msg, source = ""):
	push_warning("[WARN]" + format_source(source) + " " + str(msg))

func error(msg, source = ""):
	push_error("[ERROR]" + format_source(source) + " " + str(msg))

func format_source(source):
	if source == "":
		return ""
	return "[" + str(source) + "]"
