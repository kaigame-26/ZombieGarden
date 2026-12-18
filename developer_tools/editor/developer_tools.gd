
@tool
extends EditorScript


const REPORT_PATH := "res://ZombieGarden_Project_Report.md"

# Các thư mục không cần quét
const EXCLUDED_DIRS := [
	".godot",
	".git",
	".import",
	"__pycache__"
]

# Các định dạng văn bản cần thu thập nội dung
const TEXT_EXTENSIONS := [
	"gd",
	"tscn",
	"tres",
	"godot",
	"cfg",
	"json",
	"md",
	"txt",
	"shader",
	"gdshader"
]


var all_files: Array[String] = []
var report := ""


func _run() -> void:
	all_files.clear()
	report = ""

	print("====================================")
	print("ZOMBIEGARDEN PROJECT SCANNER")
	print("Scanning project...")
	print("====================================")

	scan_directory("res://")

	all_files.sort()

	generate_report()

	var file := FileAccess.open(REPORT_PATH, FileAccess.WRITE)

	if file == null:
		push_error("Không thể tạo Project Report!")
		return

	file.store_string(report)
	file.close()

	print(" ")
	print("PROJECT SCAN COMPLETED!")
	print("Files found: ", all_files.size())
	print("Report saved: ", REPORT_PATH)
	print("====================================")


# ==========================================
# SCAN DIRECTORY
# ==========================================

func scan_directory(path: String) -> void:
	var dir := DirAccess.open(path)

	if dir == null:
		return

	dir.list_dir_begin()

	var entry := dir.get_next()

	while entry != "":
		if entry.begins_with("."):
			entry = dir.get_next()
			continue

		var full_path := path.path_join(entry)

		if dir.current_is_dir():
			if not EXCLUDED_DIRS.has(entry):
				scan_directory(full_path)
		else:
			all_files.append(full_path)

		entry = dir.get_next()

	dir.list_dir_end()


# ==========================================
# GENERATE REPORT
# ==========================================

func generate_report() -> void:
	report += "# ZOMBIEGARDEN PROJECT REPORT\n\n"

	report += "Generated automatically by Developer Tools.\n\n"

	report += "## 1. PROJECT OVERVIEW\n\n"
	report += "- Total files: " + str(all_files.size()) + "\n"
	report += "- Godot version: " + str(Engine.get_version_info()) + "\n\n"

	report += "## 2. PROJECT STRUCTURE\n\n"
	report += "```text\n"

	for path in all_files:
		report += path.replace("res://", "") + "\n"

	report += "```\n\n"

	report += "## 3. SOURCE FILE CONTENTS\n\n"

	for path in all_files:
		var extension := path.get_extension().to_lower()

		if TEXT_EXTENSIONS.has(extension):
			append_file_content(path)

	report += "\n## 4. END OF REPORT\n"


# ==========================================
# APPEND FILE CONTENT
# ==========================================

func append_file_content(path: String) -> void:
	var content := FileAccess.get_file_as_string(path)

	report += "### FILE: " + path + "\n\n"
	report += "```text\n"
	report += content
	report += "\n```\n\n"

	print("Scanned: ", path)
